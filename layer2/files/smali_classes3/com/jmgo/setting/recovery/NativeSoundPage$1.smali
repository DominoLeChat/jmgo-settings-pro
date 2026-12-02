.class Lcom/jmgo/setting/recovery/NativeSoundPage$1;
.super Ljava/lang/Object;
.source "NativeSoundPage.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/NativeSoundPage;-><init>(Landroid/content/Context;Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/FrameLayout$LayoutParams;Landroid/view/View;Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/recovery/NativeSoundPage;

.field final synthetic val$host:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/NativeSoundPage;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage$1;->this$0:Lcom/jmgo/setting/recovery/NativeSoundPage;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/NativeSoundPage$1;->val$host:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 108
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 110
    iget-object p1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage$1;->this$0:Lcom/jmgo/setting/recovery/NativeSoundPage;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/NativeSoundPage;->access$000(Lcom/jmgo/setting/recovery/NativeSoundPage;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 111
    iget-object p1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage$1;->this$0:Lcom/jmgo/setting/recovery/NativeSoundPage;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/NativeSoundPage;->access$002(Lcom/jmgo/setting/recovery/NativeSoundPage;Z)Z

    .line 112
    iget-object p1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage$1;->val$host:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage$1;->this$0:Lcom/jmgo/setting/recovery/NativeSoundPage;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/NativeSoundPage;->access$100(Lcom/jmgo/setting/recovery/NativeSoundPage;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/jmgo/setting/recovery/NativePaneWidth;->restore(Landroid/view/View;I)V

    .line 113
    iget-object p1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage$1;->this$0:Lcom/jmgo/setting/recovery/NativeSoundPage;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/NativeSoundPage;->access$200(Lcom/jmgo/setting/recovery/NativeSoundPage;)Landroid/widget/PopupWindow$OnDismissListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage$1;->this$0:Lcom/jmgo/setting/recovery/NativeSoundPage;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/NativeSoundPage;->access$200(Lcom/jmgo/setting/recovery/NativeSoundPage;)Landroid/widget/PopupWindow$OnDismissListener;

    move-result-object p1

    invoke-interface {p1}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    .line 114
    :cond_0
    const-string p1, "JMGO_NATIVE_SOUND_PAGE"

    const-string v0, "DETACHED_NATIVE_PAGE"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :cond_1
    return-void
.end method
