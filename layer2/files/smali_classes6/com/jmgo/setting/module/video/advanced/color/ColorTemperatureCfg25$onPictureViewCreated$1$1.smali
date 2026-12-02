.class public final Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;
.super Ljava/lang/Object;
.source "ColorTemperatureCfg25.kt"

# interfaces
.implements Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->invoke(Ljava/lang/String;II)V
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
        "com/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1",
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
.field final synthetic $checkedId:I

.field final synthetic $tipsDialog:Lcom/jmgo/setting/widget/CommonDialog;

.field final synthetic this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/widget/CommonDialog;Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;I)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->$tipsDialog:Lcom/jmgo/setting/widget/CommonDialog;

    iput-object p2, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    iput p3, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->$checkedId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelClick()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->$tipsDialog:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    .line 2
    sget-object v0, Lcom/jmgo/setting/data/video/brightness/ColorData;->Companion:Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/data/video/brightness/ColorBean;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    .line 3
    invoke-virtual {v2}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/jmgo/setting/data/video/brightness/ColorData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/brightness/ColorData;

    move-result-object v0

    .line 4
    invoke-virtual {v1}, Lcom/jmgo/setting/data/video/brightness/ColorBean;->getTemperature()I

    move-result v1

    .line 5
    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/brightness/ColorData;->setTemperature(I)V

    :cond_0
    return-void
.end method

.method public onOkClick()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->$tipsDialog:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "colortemp_auto_settings_color_tem"

    const/4 v2, 0x0

    .line 3
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 4
    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    iget v1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;->$checkedId:I

    invoke-static {v0, v1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->access$doRadioCheck(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;I)V

    return-void
.end method
