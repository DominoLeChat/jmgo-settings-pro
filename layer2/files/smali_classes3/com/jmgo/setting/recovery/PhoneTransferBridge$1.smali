.class Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;
.super Ljava/lang/Object;
.source "PhoneTransferBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/PhoneTransferBridge;->show(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field oldText:Ljava/lang/String;

.field final synthetic val$popup:[Landroid/widget/PopupWindow;

.field final synthetic val$server:Lcom/jmgo/setting/recovery/PhoneTransferServer;

.field final synthetic val$state:Landroid/widget/TextView;

.field final synthetic val$text:Landroid/widget/TextView;


# direct methods
.method constructor <init>([Landroid/widget/PopupWindow;Lcom/jmgo/setting/recovery/PhoneTransferServer;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 188
    iput-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$popup:[Landroid/widget/PopupWindow;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$server:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$state:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$text:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    const-string p1, ""

    iput-object p1, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->oldText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 191
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$popup:[Landroid/widget/PopupWindow;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$popup:[Landroid/widget/PopupWindow;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 192
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->access$000()Lcom/jmgo/setting/recovery/PhoneTransferServer;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$server:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    if-eq v0, v1, :cond_1

    return-void

    .line 193
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$server:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->isOpen()Z

    move-result v0

    if-nez v0, :cond_2

    .line 194
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$server:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->close()V

    .line 195
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$state:Landroid/widget/TextView;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s490:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    return-void

    .line 198
    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$state:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$server:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    iget-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$server:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->receivedText()Ljava/lang/String;

    move-result-object v0

    .line 200
    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->oldText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 201
    iput-object v0, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->oldText:Ljava/lang/String;

    .line 202
    iget-object v1, p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;->val$text:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    :cond_3
    invoke-static {}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->access$100()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x190

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 205
    return-void

    .line 191
    :cond_4
    :goto_0
    return-void
.end method
