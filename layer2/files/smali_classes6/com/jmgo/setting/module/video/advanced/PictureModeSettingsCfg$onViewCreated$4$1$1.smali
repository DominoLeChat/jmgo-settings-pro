.class public final Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;
.super Ljava/lang/Object;
.source "PictureModeSettingsCfg.kt"

# interfaces
.implements Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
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
        "com/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1",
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
.field final synthetic $this_run:Lcom/jmgo/setting/widget/CommonDialog;

.field final synthetic this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;Lcom/jmgo/setting/widget/CommonDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    iput-object p2, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelClick()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    return-void
.end method

.method public onOkClick()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeEditStatusKt;->updatePictureModeEditStatus(Landroid/content/Context;Z)V

    .line 2
    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    iget-object v2, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    invoke-virtual {v2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->getPictureModeBean()Lcom/jmgo/setting/data/video/PictureModeBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jmgo/setting/data/video/PictureModeBean;->getPictureMode()Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_PICTURE_MODE;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->resetPictureMode(I)V

    .line 4
    sget-object v0, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->Companion:Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;

    iget-object v2, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    invoke-virtual {v2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/data/video/brightness/BrightnessData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/BrightnessData;

    move-result-object v0

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/data/video/brightness/BrightnessData;->setDarkDetailEnhance(I)V

    .line 5
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg;

    invoke-virtual {v2}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1104ac

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 6
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/PictureModeSettingsCfg$onViewCreated$4$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    return-void
.end method
