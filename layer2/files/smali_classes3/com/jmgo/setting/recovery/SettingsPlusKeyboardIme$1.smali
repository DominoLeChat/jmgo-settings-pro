.class Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;
.super Ljava/lang/Object;
.source "SettingsPlusKeyboardIme.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->beginRepeat(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

.field final synthetic val$generation:I

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Landroid/view/View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 347
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->val$view:Landroid/view/View;

    iput p3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 349
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$200(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->val$view:Landroid/view/View;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$300(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->val$generation:I

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$400(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)I

    move-result v1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 352
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$600(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Ljava/util/IdentityHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->val$view:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 353
    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$500(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    return-void

    .line 354
    :cond_1
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 355
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$700(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 356
    return-void

    .line 350
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$500(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    return-void
.end method
