.class public final Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;
.super Ljava/lang/Object;
.source "LightCfg70.kt"

# interfaces
.implements Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4;->onMaxOver(Z)V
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
        "com/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1",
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

.field final synthetic $value:Z

.field final synthetic this$0:Lcom/jmgo/setting/module/light/LightCfg70;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/widget/CommonDialog;Lcom/jmgo/setting/module/light/LightCfg70;Z)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    iput-object p2, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    iput-boolean p3, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->$value:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/jmgo/setting/module/light/LightCfg70;)V
    .locals 0

    invoke-static {p0}, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->onOkClick$lambda-0(Lcom/jmgo/setting/module/light/LightCfg70;)V

    return-void
.end method

.method private static final onOkClick$lambda-0(Lcom/jmgo/setting/module/light/LightCfg70;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/jmgo/setting/module/light/LightCfg70;->access$getScrollMixView$p(Lcom/jmgo/setting/module/light/LightCfg70;)Lcom/jmgo/setting/widget7/ScrollMixView;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshLightLayout(Lcom/jmgo/setting/data/light/LightData;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onCancelClick()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    return-void
.end method

.method public onOkClick()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    .line 2
    sget-object v0, Lcom/jmgo/setting/data/video/HdrData;->Companion:Lcom/jmgo/setting/data/video/HdrData$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/HdrData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/HdrData;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/HdrData;->changeColorTempAuto(I)V

    .line 3
    sget-object v0, Lcom/jmgo/setting/data/light/LightData;->Companion:Lcom/jmgo/setting/data/light/LightData$Companion;

    iget-object v1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/light/LightData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/light/LightData;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->$value:Z

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/light/LightData;->changOverlap(I)V

    .line 4
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v1, p0, Lcom/jmgo/setting/module/light/LightCfg70$onViewCreated$4$onMaxOver$1$1;->this$0:Lcom/jmgo/setting/module/light/LightCfg70;

    new-instance v2, Lcom/jmgo/setting/module/light/d;

    invoke-direct {v2, v1}, Lcom/jmgo/setting/module/light/d;-><init>(Lcom/jmgo/setting/module/light/LightCfg70;)V

    const-wide/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
