.class public final synthetic Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/reflect/Method;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/reflect/Method;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;->f$1:Ljava/lang/reflect/Method;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;->f$2:Landroid/view/View;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;->f$1:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;->f$2:Landroid/view/View;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-static/range {v0 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusSystemExtras;->lambda$attachSystemPage$2(Landroid/content/Context;Ljava/lang/reflect/Method;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
