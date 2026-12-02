.class public final synthetic Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    iput p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda0;->f$0:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    iget v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda0;->f$2:I

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->lambda$focusGrid$3$com-jmgo-setting-recovery-SettingsPlusKeyboardIme(IILandroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
