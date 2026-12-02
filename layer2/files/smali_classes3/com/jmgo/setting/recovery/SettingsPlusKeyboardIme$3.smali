.class Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;
.super Ljava/lang/Object;
.source "SettingsPlusKeyboardIme.java"

# interfaces
.implements Landroid/speech/RecognitionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->startVoice()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

.field final synthetic val$generation:I

.field final synthetic val$locale:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;I)V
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

    .line 991
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->val$locale:Ljava/lang/String;

    iput p3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->val$generation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBeginningOfSpeech()V
    .locals 0

    .line 998
    return-void
.end method

.method public onBufferReceived([B)V
    .locals 0

    .line 1000
    return-void
.end method

.method public onEndOfSpeech()V
    .locals 2

    .line 1002
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VOICE_RECOGNIZING locale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->val$locale:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_SETTINGS_IME"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1003
    return-void
.end method

.method public onError(I)V
    .locals 4

    .line 1005
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "error_code_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ime_voice"

    const-string v3, "recognizer"

    invoke-static {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1007
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s637:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1600(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    .line 1008
    return-void
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0

    .line 1022
    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 0

    .line 1021
    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 3

    .line 993
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1402(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Z)Z

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1500(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    .line 994
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "VOICE_READY locale="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->val$locale:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JMGO_SETTINGS_IME"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 995
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const-string v0, "recognizer"

    const-string v1, "ready"

    const-string v2, "ime_voice"

    invoke-static {p1, v2, v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 997
    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 4

    .line 1010
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const-string v1, "recognizer"

    const-string v2, "results_received"

    const-string v3, "ime_voice"

    invoke-static {v0, v3, v1, v2}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1012
    iget v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->val$generation:I

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$400(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)I

    move-result v1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1300(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1013
    :cond_0
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 1015
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1016
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 1017
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 1019
    :cond_1
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    const-string v0, ""

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;->this$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->access$1600(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    .line 1020
    return-void

    .line 1012
    :cond_2
    :goto_0
    return-void
.end method

.method public onRmsChanged(F)V
    .locals 0

    .line 999
    return-void
.end method
