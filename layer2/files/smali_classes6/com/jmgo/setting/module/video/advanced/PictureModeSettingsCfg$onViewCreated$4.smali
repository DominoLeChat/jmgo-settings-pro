.class final Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4;
.super Lkotlin/jvm/internal/Lambda;
.source "PictureModeSettingsCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;->onViewCreated(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/jmgo/setting/widget/ConfigItem;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Lcom/jmgo/setting/widget/ConfigItem;",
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
.field final synthetic this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 3
    .param p1    # Lcom/jmgo/setting/widget/ConfigItem;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    new-instance p1, Lcom/jmgo/setting/widget/CommonDialog;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/jmgo/setting/widget/CommonDialog;-><init>(Landroid/content/Context;Z)V

    .line 3
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4;->this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    .line 4
    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f11057e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "resources.getString(R.st\u2026.projection_pic_reset_ok)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget/CommonDialog;->setOkStr(Ljava/lang/String;)V

    .line 5
    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f11057d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "resources.getString(R.st\u2026jection_pic_reset_cancle)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget/CommonDialog;->setCancelStr(Ljava/lang/String;)V

    .line 6
    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f110580

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "resources.getString(R.st\u2026ojection_pic_reset_title)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget/CommonDialog;->setTitle(Ljava/lang/String;)V

    .line 7
    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1104ab

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "resources.getString(R.st\u2026re_setting_reset_content)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget/CommonDialog;->setMessage(Ljava/lang/String;)V

    .line 8
    new-instance v1, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;

    invoke-direct {v1, v0, p1}, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;-><init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;Lcom/jmgo/setting/widget/CommonDialog;)V

    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget/CommonDialog;->setDialogClickListen(Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;)Lcom/jmgo/setting/widget/CommonDialog;

    move-result-object p1

    .line 9
    invoke-virtual {p1}, Lcom/jmgo/setting/widget/CommonDialog;->show()V

    return-void
.end method
