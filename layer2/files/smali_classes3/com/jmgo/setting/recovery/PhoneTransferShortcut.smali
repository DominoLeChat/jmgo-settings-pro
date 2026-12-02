.class public final Lcom/jmgo/setting/recovery/PhoneTransferShortcut;
.super Ljava/lang/Object;
.source "PhoneTransferShortcut.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JMGO_PHONE_SHORTCUT"

.field private static active:Landroid/app/Dialog;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dispatch(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 25
    const-string v0, "OPEN_PHONE_TRANSFER"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 26
    :cond_0
    sget-object p1, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/jmgo/setting/recovery/PhoneTransferShortcut$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/PhoneTransferShortcut$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 27
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$dispatch$0(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->open(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$open$1(Landroid/app/Dialog;)V
    .locals 1

    .line 57
    sget-object v0, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    .line 58
    :cond_0
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 59
    const-string p0, "JMGO_PHONE_SHORTCUT"

    const-string v0, "TRANSFER_SHORTCUT_CLOSED"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    return-void
.end method

.method static synthetic lambda$open$2(Landroid/app/Dialog;Landroid/view/View;Landroid/content/Context;)V
    .locals 1

    .line 54
    sget-object v0, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    if-eq v0, p0, :cond_0

    return-void

    .line 55
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    return-void

    .line 56
    :cond_1
    new-instance v0, Lcom/jmgo/setting/recovery/PhoneTransferShortcut$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/PhoneTransferShortcut$$ExternalSyntheticLambda2;-><init>(Landroid/app/Dialog;)V

    invoke-static {p2, p1, v0}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->show(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 61
    return-void
.end method

.method private static open(Landroid/content/Context;)V
    .locals 8

    .line 30
    const-string v0, "JMGO_PHONE_SHORTCUT"

    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 31
    :cond_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 32
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s513:Ljava/lang/String;

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 33
    return-void

    .line 36
    :cond_1
    const/4 v1, 0x0

    :try_start_0
    sget-object v3, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    if-eqz v3, :cond_2

    sget-object v3, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    invoke-virtual {v3}, Landroid/app/Dialog;->dismiss()V

    sput-object v1, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    .line 37
    :cond_2
    new-instance v3, Landroid/app/Dialog;

    const v4, 0x1030010

    invoke-direct {v3, p0, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 38
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 39
    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 40
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    .line 41
    if-eqz v5, :cond_3

    .line 42
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v5, v6}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 43
    const/16 v6, 0x7f6

    invoke-virtual {v5, v6}, Landroid/view/Window;->setType(I)V

    .line 44
    const/16 v6, 0x33

    invoke-virtual {v5, v6}, Landroid/view/Window;->setGravity(I)V

    .line 45
    const/16 v6, 0x38

    invoke-virtual {v5, v6}, Landroid/view/Window;->addFlags(I)V

    .line 48
    invoke-virtual {v5, v2, v2}, Landroid/view/Window;->setLayout(II)V

    .line 49
    invoke-virtual {v5}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v6

    const/4 v7, 0x0

    iput v7, v6, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 50
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 51
    invoke-virtual {v5, v2, v2}, Landroid/view/Window;->setLayout(II)V

    .line 52
    sput-object v3, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    .line 53
    sget-object v5, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->MAIN:Landroid/os/Handler;

    new-instance v6, Lcom/jmgo/setting/recovery/PhoneTransferShortcut$$ExternalSyntheticLambda1;

    invoke-direct {v6, v3, v4, p0}, Lcom/jmgo/setting/recovery/PhoneTransferShortcut$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;Landroid/view/View;Landroid/content/Context;)V

    const-wide/16 v3, 0x64

    invoke-virtual {v5, v6, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 62
    const-string v3, "TRANSFER_SHORTCUT_REQUESTED"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    goto :goto_1

    .line 41
    :cond_3
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Missing overlay window"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    :catchall_0
    move-exception v3

    .line 64
    const-string v4, "transfer"

    const-string v5, "shortcut"

    invoke-static {p0, v4, v5, v3}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 65
    const-string v4, "TRANSFER_SHORTCUT_FAILED"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    sget-object v0, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    if-eqz v0, :cond_4

    :try_start_1
    sget-object v0, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :goto_0
    sput-object v1, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->active:Landroid/app/Dialog;

    .line 67
    :cond_4
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s514:Ljava/lang/String;

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 69
    :goto_1
    return-void
.end method
