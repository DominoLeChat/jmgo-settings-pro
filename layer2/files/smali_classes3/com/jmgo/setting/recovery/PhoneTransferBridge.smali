.class public final Lcom/jmgo/setting/recovery/PhoneTransferBridge;
.super Ljava/lang/Object;
.source "PhoneTransferBridge.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "JMGO_PHONE_TRANSFER_UI"

.field private static volatile active:Lcom/jmgo/setting/recovery/PhoneTransferServer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/jmgo/setting/recovery/PhoneTransferServer;
    .locals 1

    .line 31
    sget-object v0, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->active:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    return-object v0
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    .line 31
    sget-object v0, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static attachSystemPage(Landroid/view/View;)V
    .locals 10

    .line 59
    const-string v0, "JMGO_PHONE_TRANSFER_UI"

    instance-of v1, p0, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_3

    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 60
    :cond_0
    move-object v1, p0

    check-cast v1, Landroid/widget/LinearLayout;

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 63
    const/4 v2, 0x0

    :goto_0
    :try_start_0
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "settings_plus_phone_transfer"

    if-ge v2, v3, :cond_2

    .line 64
    :try_start_1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    .line 63
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 65
    :cond_2
    const-string v2, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 66
    const-string v3, "kotlin.jvm.functions.Function1"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 67
    const-string v5, "kotlin.Unit"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "INSTANCE"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 68
    const-class v7, Landroid/content/Context;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 69
    invoke-virtual {v7, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 70
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v8

    new-instance v9, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda5;

    invoke-direct {v9, p0, v7, v5}, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda5;-><init>(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;)V

    invoke-static {v4, v8, v9}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    .line 82
    const-string v4, "buildButton"

    const-class v5, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    const-class v9, Ljava/lang/String;

    filled-new-array {v5, v8, v9, v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "button"

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s60:Ljava/lang/String;

    filled-new-array {v4, v5, v6, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 83
    invoke-virtual {v3, v7, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    const-string p0, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v3, "addConfigItem"

    const-class v4, Landroid/widget/LinearLayout;

    filled-new-array {v4, v2}, [Ljava/lang/Class;

    move-result-object v2

    .line 85
    invoke-virtual {p0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    filled-new-array {v1, v7}, [Ljava/lang/Object;

    move-result-object v1

    .line 86
    invoke-virtual {p0, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    const-string p0, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v1, "showPopString"

    const-class v2, Landroid/view/View;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    .line 88
    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s491:Ljava/lang/String;

    filled-new-array {v7, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 89
    invoke-virtual {p0, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    const-string p0, "SYSTEM_PHONE_TRANSFER_ROW_ATTACHED"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 91
    goto :goto_1

    :catchall_0
    move-exception p0

    const-string v1, "PHONE_TRANSFER_ROW_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    :goto_1
    return-void

    .line 59
    :cond_3
    :goto_2
    return-void
.end method

.method private static button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 2

    .line 46
    const/16 v0, 0xe

    const v1, -0x160b13

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 47
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 48
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 49
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 50
    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 51
    new-instance v0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p0}, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 55
    new-instance p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda1;

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    return-object p1
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 37
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private static label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 40
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 42
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 43
    return-object v0
.end method

.method static synthetic lambda$attachSystemPage$2(Landroid/content/Context;Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 72
    const-string v0, "invoke"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->show(Landroid/content/Context;Landroid/view/View;)V

    .line 74
    return-object p2

    .line 76
    :cond_0
    const-string p0, "hashCode"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 77
    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 78
    :cond_1
    const-string p0, "equals"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 79
    const/4 p0, 0x0

    if-eqz p5, :cond_2

    array-length p1, p5

    if-lez p1, :cond_2

    aget-object p1, p5, p0

    if-ne p3, p1, :cond_2

    const/4 p0, 0x1

    :cond_2
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 80
    :cond_3
    const-string p0, "Settings+ phone transfer"

    return-object p0
.end method

.method static synthetic lambda$button$0(Landroid/widget/TextView;Landroid/content/Context;Landroid/view/View;Z)V
    .locals 0

    .line 52
    const/4 p2, 0x0

    invoke-static {p1, p3, p2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 53
    if-eqz p3, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const p1, -0x160b13

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    return-void
.end method

.method static synthetic lambda$button$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 55
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$3(Lcom/jmgo/setting/recovery/PhoneTransferServer;Landroid/content/Context;)V
    .locals 4

    .line 152
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->receivedText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 153
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s492:Ljava/lang/String;

    invoke-static {p1, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 154
    return-void

    .line 156
    :cond_0
    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 157
    if-eqz v0, :cond_1

    .line 158
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s493:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->receivedText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 159
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s494:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 160
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PHONE_TEXT_COPIED chars="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->receivedText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_PHONE_TRANSFER_UI"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    :cond_1
    return-void
.end method

.method static synthetic lambda$show$4([Landroid/widget/PopupWindow;)V
    .locals 1

    .line 163
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method static synthetic lambda$show$5(Lcom/jmgo/setting/recovery/PhoneTransferServer;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 1

    .line 208
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->close()V

    .line 209
    sget-object v0, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->active:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    if-ne v0, p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->active:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    .line 210
    :cond_0
    sget-object p0, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 211
    const-string p0, "JMGO_PHONE_TRANSFER_UI"

    const-string p1, "PHONE_TRANSFER_DIALOG_CLOSED"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    if-eqz p2, :cond_1

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 213
    :cond_1
    return-void
.end method

.method private static qrBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/zxing/WriterException;
        }
    .end annotation

    .line 94
    new-instance v0, Lcom/google/zxing/qrcode/QRCodeWriter;

    invoke-direct {v0}, Lcom/google/zxing/qrcode/QRCodeWriter;-><init>()V

    sget-object v1, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    invoke-virtual {v0, p0, v1, p1, p1}, Lcom/google/zxing/qrcode/QRCodeWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;II)Lcom/google/zxing/common/BitMatrix;

    move-result-object p0

    .line 95
    invoke-virtual {p0}, Lcom/google/zxing/common/BitMatrix;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/google/zxing/common/BitMatrix;->getHeight()I

    move-result v0

    .line 96
    mul-int v1, p1, v0

    new-array v1, v1, [I

    .line 97
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    move v4, v2

    :goto_1
    if-ge v4, p1, :cond_1

    .line 98
    mul-int v5, v3, p1

    add-int/2addr v5, v4

    invoke-virtual {p0, v4, v3}, Lcom/google/zxing/common/BitMatrix;->get(II)Z

    move-result v6

    if-eqz v6, :cond_0

    const/high16 v6, -0x1000000

    goto :goto_2

    :cond_0
    const/4 v6, -0x1

    :goto_2
    aput v6, v1, v5

    .line 97
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 99
    :cond_2
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, p1, v0, p0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static show(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 101
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->show(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static show(Landroid/content/Context;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 16

    .line 103
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    const-string v3, "JMGO_PHONE_TRANSFER_UI"

    const-string v0, "KD11CN"

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 105
    :cond_0
    const/4 v5, 0x1

    :try_start_0
    sget-object v0, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->active:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    .line 106
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->close()V

    .line 107
    :cond_1
    new-instance v0, Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-direct {v0, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;-><init>(Landroid/content/Context;)V

    .line 108
    sput-object v0, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->active:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    .line 109
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 111
    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {v1, v7}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v1, v7}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v6, v8, v10, v7, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 113
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s60:Ljava/lang/String;

    const/16 v8, 0x14

    const v10, -0xa0a0e

    invoke-static {v1, v7, v8, v10}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 114
    const-string v8, "sans-serif-medium"

    const/4 v10, 0x0

    invoke-static {v8, v10}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 115
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41f80000    # 31.0f

    invoke-static {v1, v11}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v11

    const/4 v12, -0x1

    invoke-direct {v8, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s495:Ljava/lang/String;

    const v8, -0x47383c

    const/16 v11, 0xd

    invoke-static {v1, v7, v11, v8}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 119
    const/4 v8, 0x2

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 120
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42180000    # 38.0f

    invoke-static {v1, v14}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v13, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 122
    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->url()Ljava/lang/String;

    move-result-object v13

    const/high16 v14, 0x43480000    # 200.0f

    invoke-static {v1, v14}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v13, v15}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->qrBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v13

    .line 123
    invoke-virtual {v7, v13}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 124
    invoke-virtual {v7, v12}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 125
    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v7, v15, v9, v4, v13}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 126
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v14}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v14}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v4, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 127
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 128
    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 129
    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 130
    invoke-virtual {v6, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "http://"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->shortAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const v7, -0x1d0d1a

    invoke-static {v1, v4, v11, v7}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 132
    const/16 v7, 0x11

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 133
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41e00000    # 28.0f

    invoke-static {v1, v13}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v9, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s496:Ljava/lang/String;

    const/16 v9, 0xc

    const v13, -0x514447

    invoke-static {v1, v4, v9, v13}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 137
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 138
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 139
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42140000    # 37.0f

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v7, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->status()Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0xe

    const v9, -0x691b53

    invoke-static {v1, v4, v7, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 141
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 142
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42000000    # 32.0f

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v7, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s497:Ljava/lang/String;

    const v9, -0x2c2026

    invoke-static {v1, v7, v11, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->label(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 144
    const/4 v9, 0x3

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 145
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 146
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42500000    # 52.0f

    invoke-static {v1, v11}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 149
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 150
    new-array v11, v5, [Landroid/widget/PopupWindow;

    const/4 v13, 0x0

    aput-object v13, v11, v10

    .line 151
    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s498:Ljava/lang/String;

    new-instance v14, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda2;

    invoke-direct {v14, v0, v1}, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/PhoneTransferServer;Landroid/content/Context;)V

    invoke-static {v1, v13, v14}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v13

    .line 163
    sget-object v14, Lcom/jmgo/setting/plus/Tr;->s141:Ljava/lang/String;

    new-instance v15, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda3;

    invoke-direct {v15, v11}, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda3;-><init>([Landroid/widget/PopupWindow;)V

    invoke-static {v1, v14, v15}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->button(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v14

    .line 164
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42340000    # 45.0f

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v15, v10, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 165
    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 166
    invoke-virtual {v9, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v13

    const/4 v15, 0x0

    invoke-direct {v10, v15, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 168
    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 169
    invoke-virtual {v9, v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v8

    const/4 v10, -0x1

    invoke-direct {v5, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v5, v5

    const v8, 0x3efae148    # 0.49f

    mul-float/2addr v5, v8

    float-to-int v5, v5

    .line 173
    const/high16 v8, 0x43f00000    # 480.0f

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 174
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v9, 0x41c80000    # 25.0f

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v9

    sub-int/2addr v8, v9

    .line 175
    new-instance v9, Landroid/widget/ScrollView;

    invoke-direct {v9, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 176
    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 177
    new-instance v10, Landroid/view/ViewGroup$LayoutParams;

    const/4 v12, -0x2

    const/4 v13, -0x1

    invoke-direct {v10, v13, v12}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    new-instance v6, Landroid/widget/PopupWindow;

    const/4 v10, 0x1

    invoke-direct {v6, v9, v5, v8, v10}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    const/4 v8, 0x0

    aput-object v6, v11, v8

    .line 180
    aget-object v6, v11, v8

    new-instance v9, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v9, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v6, v9}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 181
    aget-object v6, v11, v8

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 182
    aget-object v6, v11, v8

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v1, v9}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v6, v9}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 183
    aget-object v6, v11, v8

    const/4 v8, 0x2

    invoke-virtual {v6, v8}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    .line 184
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v6

    .line 185
    if-eqz v6, :cond_2

    invoke-virtual {v6}, Landroid/view/View;->clearFocus()V

    .line 186
    :cond_2
    const/4 v6, 0x0

    aget-object v8, v11, v6

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->dp(Landroid/content/Context;F)I

    move-result v6

    const/16 v10, 0x35

    move-object/from16 v12, p1

    invoke-virtual {v8, v12, v10, v9, v6}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 187
    invoke-virtual {v14}, Landroid/widget/TextView;->requestFocus()Z

    .line 188
    new-instance v6, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;

    invoke-direct {v6, v11, v0, v4, v7}, Lcom/jmgo/setting/recovery/PhoneTransferBridge$1;-><init>([Landroid/widget/PopupWindow;Lcom/jmgo/setting/recovery/PhoneTransferServer;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 207
    const/4 v4, 0x0

    aget-object v4, v11, v4

    new-instance v7, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda4;

    invoke-direct {v7, v0, v6, v2}, Lcom/jmgo/setting/recovery/PhoneTransferBridge$$ExternalSyntheticLambda4;-><init>(Lcom/jmgo/setting/recovery/PhoneTransferServer;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {v4, v7}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 214
    sget-object v0, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->MAIN:Landroid/os/Handler;

    const-wide/16 v7, 0x190

    invoke-virtual {v0, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RIGHT_PHONE_QR_OPEN width="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " expires=10m"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
    goto :goto_0

    .line 216
    :catchall_0
    move-exception v0

    .line 217
    sget-object v4, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->active:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    .line 218
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->close()V

    const/4 v4, 0x0

    sput-object v4, Lcom/jmgo/setting/recovery/PhoneTransferBridge;->active:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    .line 219
    :cond_3
    const-string v4, "PHONE_TRANSFER_UI_FAILED"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 220
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s499:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 221
    if-eqz v2, :cond_4

    invoke-interface/range {p2 .. p2}, Ljava/lang/Runnable;->run()V

    .line 223
    :cond_4
    :goto_0
    return-void
.end method
