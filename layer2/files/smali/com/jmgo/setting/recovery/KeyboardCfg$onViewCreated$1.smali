.class public final Lcom/jmgo/setting/recovery/KeyboardCfg$onViewCreated$1;
.super Lkotlin/jvm/internal/Lambda;
.source "KeyboardCfg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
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


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/recovery/KeyboardCfg;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/recovery/KeyboardCfg;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/recovery/KeyboardCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/recovery/KeyboardCfg;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/KeyboardCfg$onViewCreated$1;->invoke(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 3

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p2, p0, Lcom/jmgo/setting/recovery/KeyboardCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/recovery/KeyboardCfg;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/KeyboardCfg;->access$getImeInfos$p(Lcom/jmgo/setting/recovery/KeyboardCfg;)Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_0

    if-ltz p1, :cond_0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge p1, p3, :cond_0

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/recovery/KeyboardHelper$ImeInfo;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/KeyboardCfg$onViewCreated$1;->this$0:Lcom/jmgo/setting/recovery/KeyboardCfg;

    invoke-virtual {v1}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v2

    const-string p1, "android.permission.WRITE_SECURE_SETTINGS"

    const-string p2, "permission_required_write_secure_settings"

    invoke-static {v2, p1, p2}, Lcom/jmgo/setting/recovery/PrivilegedPermissionGuard;->requirePermission(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, v0, Lcom/jmgo/setting/recovery/KeyboardHelper$ImeInfo;->id:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/jmgo/setting/recovery/KeyboardHelper;->setDefaultIme(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {v1}, Lcom/jmgo/setting/recovery/KeyboardCfg;->access$getParentPage$p(Lcom/jmgo/setting/recovery/KeyboardCfg;)Lcom/jmgo/setting/module/general/GeneralPage;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v1}, Lcom/jmgo/setting/module/general/GeneralPage;->access$getKeyboardItem$p(Lcom/jmgo/setting/module/general/GeneralPage;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/jmgo/setting/recovery/KeyboardHelper$ImeInfo;->label:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
