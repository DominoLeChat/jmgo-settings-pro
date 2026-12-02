.class public final synthetic Lcom/jmgo/setting/module/projection24/ailocation/b;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic a:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/module/projection24/ailocation/b;->a:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/module/projection24/ailocation/b;->a:Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;

    check-cast p1, Lcom/jmgo/setting/data/projection/AiLocationBean;

    invoke-static {v0, p1}, Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;->a(Lcom/jmgo/setting/module/projection24/ailocation/AiLocationCfg;Lcom/jmgo/setting/data/projection/AiLocationBean;)V

    return-void
.end method
