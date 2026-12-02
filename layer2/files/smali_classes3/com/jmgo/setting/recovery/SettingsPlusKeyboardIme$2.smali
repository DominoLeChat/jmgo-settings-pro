.class Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;
.super Ljava/lang/Object;
.source "SettingsPlusKeyboardIme.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->openQr(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

.field final synthetic val$generation:I

.field final synthetic val$session:Lcom/jmgo/setting/recovery/PhoneTransferServer;

.field final synthetic val$state:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Lcom/jmgo/setting/recovery/PhoneTransferServer;ILandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 908
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->val$session:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    iput p3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->val$generation:I

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->val$state:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 910
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$800(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Lcom/jmgo/setting/recovery/PhoneTransferServer;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->val$session:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$300(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->val$generation:I

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$400(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)I

    move-result v1

    if-eq v0, v1, :cond_0

    goto/16 :goto_1

    .line 911
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->val$session:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$900(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1000(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s635:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)V

    return-void

    .line 912
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->val$session:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->receivedText()Ljava/lang/String;

    move-result-object v0

    .line 913
    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1200(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1300(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 914
    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1202(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)Ljava/lang/String;

    .line 915
    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 916
    if-eqz v1, :cond_2

    .line 917
    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 918
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PHONE_TEXT_COMMITTED chars="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_SETTINGS_IME"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 921
    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->val$session:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status()Ljava/lang/String;

    move-result-object v0

    .line 922
    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->val$state:Landroid/widget/TextView;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s500:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 923
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s636:Ljava/lang/String;

    goto :goto_0

    :cond_3
    nop

    .line 922
    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 924
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$700(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 925
    return-void

    .line 910
    :cond_4
    :goto_1
    return-void
.end method
