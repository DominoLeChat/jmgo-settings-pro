.class Lcom/jmgo/setting/recovery/HdrScreenControls$1;
.super Ljava/lang/Object;
.source "HdrScreenControls.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/HdrScreenControls;->attach(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$panel:Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$1;->val$panel:Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 66
    iget-object p1, p0, Lcom/jmgo/setting/recovery/HdrScreenControls$1;->val$panel:Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/HdrScreenControls$Panel;->refresh()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 67
    return-void
.end method
