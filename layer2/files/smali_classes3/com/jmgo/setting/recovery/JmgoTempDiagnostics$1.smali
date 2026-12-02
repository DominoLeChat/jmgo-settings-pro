.class Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$1;
.super Ljava/lang/Object;
.source "JmgoTempDiagnostics.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->attach(Landroid/view/ViewGroup;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 71
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 72
    invoke-static {p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->stop(Landroid/view/View;)V

    return-void
.end method
