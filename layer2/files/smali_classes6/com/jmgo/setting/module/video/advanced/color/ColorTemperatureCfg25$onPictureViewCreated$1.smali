.class final Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ColorTemperatureCfg25.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->onPictureViewCreated(Landroid/view/View;)V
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
.field final synthetic this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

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

    invoke-virtual {p0, p1, p2, p3}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->invoke(Ljava/lang/String;II)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Ljava/lang/String;II)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string p3, "group"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "colorTemperatureCfg"

    .line 2
    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 3
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-virtual {p1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 p3, 0x0

    const-string v0, "colortemp_auto"

    invoke-static {p1, v0, p3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    .line 4
    iget-object p3, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    const-string v0, "colortemp_auto_settings_color_tem"

    .line 5
    invoke-static {p3, v0, p1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    .line 6
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseAutoColorTmp()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 7
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->access$getCommonDialog(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;)Lcom/jmgo/setting/widget/CommonDialog;

    move-result-object p1

    .line 8
    iget-object p3, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f1105f5

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    const-string v0, "resources.getString(R.string.set_color_tem_title)"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/widget/CommonDialog;->setTitle(Ljava/lang/String;)V

    .line 9
    iget-object p3, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f1105f4

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    const-string v0, "resources.getString(R.st\u2026ng.set_color_tem_summary)"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/widget/CommonDialog;->setMessage(Ljava/lang/String;)V

    .line 10
    iget-object p3, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f1105f3

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    const-string v0, "resources.getString(R.string.set_color_tem_ok)"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/widget/CommonDialog;->setOkStr(Ljava/lang/String;)V

    .line 11
    iget-object p3, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-virtual {p3}, Lcom/jmgo/setting/module/ModuleView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f1105f2

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    const-string v0, "resources.getString(R.string.set_color_tem_cancel)"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/widget/CommonDialog;->setCancelStr(Ljava/lang/String;)V

    .line 12
    new-instance p3, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;

    iget-object v0, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-direct {p3, p1, v0, p2}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1$1;-><init>(Lcom/jmgo/setting/widget/CommonDialog;Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;I)V

    invoke-virtual {p1, p3}, Lcom/jmgo/setting/widget/CommonDialog;->setDialogClickListen(Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;)Lcom/jmgo/setting/widget/CommonDialog;

    move-result-object p1

    .line 13
    invoke-virtual {p1}, Lcom/jmgo/setting/widget/CommonDialog;->show()V

    goto :goto_0

    .line 14
    :cond_0
    iget-object p1, p0, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25$onPictureViewCreated$1;->this$0:Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;

    invoke-static {p1, p2}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;->access$doRadioCheck(Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureCfg25;I)V

    :cond_1
    :goto_0
    return-void
.end method
