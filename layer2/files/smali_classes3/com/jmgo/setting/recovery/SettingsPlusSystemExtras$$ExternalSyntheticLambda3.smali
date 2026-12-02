.class public final synthetic Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/reflect/Method;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/reflect/Method;Landroid/view/View;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda3;->f$0:Ljava/lang/reflect/Method;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda3;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda3;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda3;->f$0:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda3;->f$1:Landroid/view/View;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda3;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras;->lambda$attachSystemPage$1(Ljava/lang/reflect/Method;Landroid/view/View;Landroid/content/Context;)V

    return-void
.end method
