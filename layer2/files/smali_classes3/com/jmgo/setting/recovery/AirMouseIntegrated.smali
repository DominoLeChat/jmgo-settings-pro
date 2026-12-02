.class public final Lcom/jmgo/setting/recovery/AirMouseIntegrated;
.super Ljava/lang/Object;
.source "AirMouseIntegrated.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;,
        Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;
    }
.end annotation


# static fields
.field static final CCCD:Ljava/util/UUID;

.field static final COMMAND:Ljava/util/UUID;

.field static final MAIN:Landroid/os/Handler;

.field static final NOTIFY:Ljava/util/UUID;

.field static final SERVICE:Ljava/util/UUID;

.field static final TAG:Ljava/lang/String; = "JMGO_V68_AIRMOUSE"

.field private static current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

.field private static volatile service:Landroid/accessibilityservice/AccessibilityService;

.field private static volatile swallowBackUp:Z


# instance fields
.field private active:Z

.field private algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

.field private backDown:Z

.field private final calCount:[I

.field private calibrating:Z

.field private captureStarted:J

.field private captureStep:I

.field private final cb:Landroid/bluetooth/BluetoothGattCallback;

.field private clickDown:Z

.field private command:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private count:I

.field private gatt:Landroid/bluetooth/BluetoothGatt;

.field private final h:Landroid/os/Handler;

.field private height:I

.field private final host:Landroid/accessibilityservice/AccessibilityService;

.field private listener:Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;

.field private nativeFracX:D

.field private nativeFracY:D

.field private nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

.field private node:Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;

.field private packets:I

.field private pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

.field private px:F

.field private py:F

.field private stopping:Z

.field private streaming:Z

.field private final sum:[[F

.field private validTurn:I

.field private watchdog:Ljava/lang/Runnable;

.field private width:I

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 17
    const-string v0, "00003661-0000-1000-8000-00805f9b34fb"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->SERVICE:Ljava/util/UUID;

    .line 18
    const-string v0, "00007264-0000-1000-8000-00805f9b34fb"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->NOTIFY:Ljava/util/UUID;

    .line 19
    const-string v0, "0000656e-0000-1000-8000-00805f9b34fb"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->COMMAND:Ljava/util/UUID;

    .line 20
    const-string v0, "00002902-0000-1000-8000-00805f9b34fb"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->CCCD:Ljava/util/UUID;

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->MAIN:Landroid/os/Handler;

    .line 23
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->swallowBackUp:Z

    return-void
.end method

.method private constructor <init>(Landroid/accessibilityservice/AccessibilityService;Z)V
    .locals 5

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->MAIN:Landroid/os/Handler;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->h:Landroid/os/Handler;

    .line 34
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeFracX:D

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeFracY:D

    .line 35
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->streaming:Z

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stopping:Z

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    .line 36
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->clickDown:Z

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->backDown:Z

    .line 37
    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->packets:I

    .line 38
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    iput v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    .line 39
    const/16 v1, 0x780

    iput v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->width:I

    const/16 v1, 0x438

    iput v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->height:I

    .line 40
    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    new-array v3, v1, [F

    fill-array-data v3, :array_1

    new-array v4, v1, [F

    fill-array-data v4, :array_2

    filled-new-array {v2, v3, v4}, [[F

    move-result-object v2

    iput-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->sum:[[F

    .line 41
    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->count:I

    const/4 v2, -0x1

    iput v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->captureStep:I

    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->validTurn:I

    .line 42
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->captureStarted:J

    .line 138
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calCount:[I

    .line 235
    new-instance v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->cb:Landroid/bluetooth/BluetoothGattCallback;

    .line 48
    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    iput-boolean p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    .line 49
    const-string p2, "window"

    invoke-virtual {p1, p2}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->wm:Landroid/view/WindowManager;

    .line 50
    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data
.end method

.method static synthetic access$000(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    return p0
.end method

.method static synthetic access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)F
    .locals 0

    .line 15
    iget p0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    return p0
.end method

.method static synthetic access$1100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)F
    .locals 0

    .line 15
    iget p0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    return p0
.end method

.method static synthetic access$200(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->command:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object p0
.end method

.method static synthetic access$202(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Landroid/bluetooth/BluetoothGattCharacteristic;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->command:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object p1
.end method

.method static synthetic access$300(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stopping:Z

    return p0
.end method

.method static synthetic access$402(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Z)Z
    .locals 0

    .line 15
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->streaming:Z

    return p1
.end method

.method static synthetic access$500(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Ljava/lang/Runnable;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->watchdog:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$600([BI)I
    .locals 0

    .line 15
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->s16([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/jmgo/setting/recovery/AirMouseIntegrated;IIIIIIJ)V
    .locals 0

    .line 15
    invoke-direct/range {p0 .. p8}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->onSensor(IIIIIIJ)V

    return-void
.end method

.method static synthetic access$800(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->close(Ljava/lang/String;)V

    return-void
.end method

.method private addCursor()V
    .locals 8

    .line 336
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 337
    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->wm:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 338
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->width:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->height:I

    .line 339
    iget v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->width:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    iget v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->height:I

    int-to-float v0, v0

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    .line 340
    new-instance v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, p0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    .line 341
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->width:I

    iget v4, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->height:I

    const/16 v6, 0x118

    const/4 v7, -0x3

    const/16 v5, 0x7f0

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 346
    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 347
    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    return-void
.end method

.method public static cancelCalibration()V
    .locals 2

    .line 97
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    iget-boolean v0, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "CAL_CANCEL"

    invoke-direct {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static captureCalibration(I)V
    .locals 5

    .line 99
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    .line 100
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-boolean v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-eqz v2, :cond_2

    iget-boolean v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->streaming:Z

    if-eqz v2, :cond_2

    if-ltz p0, :cond_2

    const/4 v2, 0x2

    if-le p0, v2, :cond_0

    goto :goto_1

    .line 104
    :cond_0
    iput p0, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->captureStep:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->captureStarted:J

    .line 105
    iput v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->count:I

    iput v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->validTurn:I

    .line 106
    nop

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->sum:[[F

    aget-object v2, v2, p0

    const/4 v3, 0x0

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 108
    :cond_1
    nop

    .line 109
    iget-object v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->h:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda4;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;I)V

    const-wide/16 v3, 0x898

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CAPTURE_BEGIN step="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "JMGO_V68_AIRMOUSE"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    return-void

    .line 101
    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->listener:Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;

    if-eqz v2, :cond_3

    iget-object v0, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->listener:Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s9:Ljava/lang/String;

    invoke-interface {v0, p0, v1, v2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;->completed(IZLjava/lang/String;)V

    .line 102
    :cond_3
    return-void
.end method

.method private click()V
    .locals 9

    .line 305
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    if-nez v0, :cond_0

    return-void

    .line 306
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    const-string v1, "JMGO_V68_AIRMOUSE"

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->connected()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 307
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->click()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 308
    const-string v0, "TRUE_HID_LEFT_CLICK"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 310
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->addCursor()V

    .line 311
    const-string v0, "NATIVE_CLICK_FAILED_SEMANTIC_FALLBACK"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    if-nez v0, :cond_3

    return-void

    .line 316
    :cond_3
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->node:Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->node:Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    float-to-int v2, v2

    iget v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    float-to-int v3, v3

    invoke-virtual {v0, v2, v3}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->click(II)Z

    move-result v0

    if-eqz v0, :cond_4

    return-void

    .line 317
    :cond_4
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 318
    const-string v2, "android.hardware.touchscreen"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 319
    const-string v2, "android.hardware.faketouch"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    goto :goto_1

    :cond_6
    :goto_0
    const/4 v0, 0x1

    .line 320
    :goto_1
    if-nez v0, :cond_7

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CLICK_UNSUPPORTED_NODE_NO_TOUCH x="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " y="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    return-void

    .line 324
    :cond_7
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iget v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    invoke-virtual {v3, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 325
    new-instance v0, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v0}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance v8, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x3c

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 326
    invoke-virtual {v0, v8}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v0

    .line 328
    :try_start_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    new-instance v3, Lcom/jmgo/setting/recovery/AirMouseIntegrated$2;

    invoke-direct {v3, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$2;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)V

    iget-object v4, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->h:Landroid/os/Handler;

    invoke-virtual {v2, v0, v3, v4}, Landroid/accessibilityservice/AccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result v0

    .line 332
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CLICK_DISPATCH "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    goto :goto_2

    :catchall_0
    move-exception v0

    const-string v2, "CLICK_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 334
    :goto_2
    return-void
.end method

.method private declared-synchronized close(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    .line 389
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->gatt:Landroid/bluetooth/BluetoothGatt;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->gatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->disconnect()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->gatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    :try_start_2
    iput-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->gatt:Landroid/bluetooth/BluetoothGatt;

    .line 390
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->streaming:Z

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stopping:Z

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    .line 391
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    if-ne v0, p0, :cond_1

    sput-object v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    .line 392
    :cond_1
    const-string v0, "JMGO_V68_AIRMOUSE"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CLOSED "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 393
    monitor-exit p0

    return-void

    .line 388
    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public static dispatchAction(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 84
    const-string v0, "AIRMOUSE_TOGGLE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 85
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->toggle(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private finishCapture(I)V
    .locals 4

    .line 113
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->captureStep:I

    if-eq v0, p1, :cond_0

    goto/16 :goto_3

    .line 114
    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->captureStep:I

    .line 115
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_1

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->count:I

    const/16 v3, 0x23

    if-lt v2, v3, :cond_2

    goto :goto_0

    :cond_1
    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->validTurn:I

    const/16 v3, 0x19

    if-lt v2, v3, :cond_2

    :goto_0
    move v0, v1

    .line 116
    :cond_2
    if-nez p1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s10:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->count:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s11:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 117
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-ne p1, v1, :cond_4

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s12:Ljava/lang/String;

    goto :goto_1

    :cond_4
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s13:Ljava/lang/String;

    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->validTurn:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s14:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 118
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CAPTURE_END step="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ok="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "JMGO_V68_AIRMOUSE"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->listener:Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->listener:Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;

    invoke-interface {v2, p1, v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;->completed(IZLjava/lang/String;)V

    .line 120
    :cond_5
    return-void

    .line 113
    :cond_6
    :goto_3
    return-void
.end method

.method private getMean(I)[F
    .locals 6

    .line 133
    const/4 v0, 0x3

    new-array v1, v0, [F

    .line 134
    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calCount:[I

    if-nez p1, :cond_0

    aget v4, v4, v2

    goto :goto_0

    :cond_0
    aget v4, v4, p1

    :goto_0
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 135
    nop

    :goto_1
    if-ge v2, v0, :cond_1

    iget-object v4, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->sum:[[F

    aget-object v4, v4, p1

    aget v4, v4, v2

    int-to-float v5, v3

    div-float/2addr v4, v5

    aput v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 136
    :cond_1
    return-object v1
.end method

.method public static isOn()Z
    .locals 1

    .line 90
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    iget-boolean v0, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$captureCalibration$0(Lcom/jmgo/setting/recovery/AirMouseIntegrated;I)V
    .locals 0

    .line 109
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->finishCapture(I)V

    return-void
.end method

.method public static onKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 153
    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    if-ne v3, v0, :cond_0

    .line 154
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-ne v3, v2, :cond_0

    sget-boolean v3, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->swallowBackUp:Z

    if-eqz v3, :cond_0

    .line 155
    sput-boolean v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->swallowBackUp:Z

    return v2

    .line 157
    :cond_0
    sget-object v3, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    .line 158
    if-eqz v3, :cond_8

    iget-boolean v4, v3, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-nez v4, :cond_8

    if-nez p0, :cond_1

    goto :goto_2

    .line 159
    :cond_1
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v4

    .line 160
    if-ne v4, v0, :cond_4

    .line 161
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, v3, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->backDown:Z

    if-nez v0, :cond_2

    .line 162
    iput-boolean v2, v3, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->backDown:Z

    sput-boolean v2, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->swallowBackUp:Z

    const-string p0, "BACK_KEY"

    invoke-direct {v3, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    goto :goto_0

    .line 163
    :cond_2
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-ne p0, v2, :cond_3

    iput-boolean v1, v3, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->backDown:Z

    .line 164
    :cond_3
    :goto_0
    return v2

    .line 166
    :cond_4
    const/16 v0, 0x17

    if-eq v4, v0, :cond_6

    const/16 v0, 0x42

    if-ne v4, v0, :cond_5

    goto :goto_1

    .line 170
    :cond_5
    return v1

    .line 167
    :cond_6
    :goto_1
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p0

    if-nez p0, :cond_7

    invoke-direct {v3}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->click()V

    .line 168
    :cond_7
    return v2

    .line 158
    :cond_8
    :goto_2
    return v1
.end method

.method private onSensor(IIIIIIJ)V
    .locals 12

    .line 275
    move-object v0, p0

    iget-boolean v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    if-eqz v1, :cond_7

    iget-boolean v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stopping:Z

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 276
    :cond_0
    iget v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->packets:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->packets:I

    .line 277
    iget-boolean v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-eqz v1, :cond_1

    move/from16 v1, p4

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-direct {p0, v1, v8, v9}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->sampleCalibration(III)V

    return-void

    .line 278
    :cond_1
    move/from16 v1, p4

    move/from16 v8, p5

    move/from16 v9, p6

    iget-object v3, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    if-nez v3, :cond_2

    return-void

    .line 279
    :cond_2
    iget-object v3, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    move v4, p1

    move v5, p2

    move v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move-wide/from16 v10, p7

    invoke-virtual/range {v3 .. v11}, Lcom/jmgo/setting/recovery/GmhNativePointer;->step(IIIIIIJ)[D

    move-result-object v1

    .line 280
    const/4 v3, 0x0

    aget-wide v3, v1, v3

    iget v5, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->width:I

    int-to-double v5, v5

    mul-double/2addr v3, v5

    double-to-float v3, v3

    aget-wide v4, v1, v2

    iget v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->height:I

    int-to-double v1, v1

    mul-double/2addr v4, v1

    double-to-float v1, v4

    .line 281
    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    const-string v4, "JMGO_V68_AIRMOUSE"

    if-eqz v2, :cond_3

    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    invoke-virtual {v2}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->connected()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 285
    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    invoke-virtual {v2}, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDx()D

    move-result-wide v5

    iget v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->width:I

    int-to-double v7, v2

    mul-double/2addr v5, v7

    iget-wide v7, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeFracX:D

    add-double/2addr v5, v7

    .line 286
    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    invoke-virtual {v2}, Lcom/jmgo/setting/recovery/GmhNativePointer;->relativeDy()D

    move-result-wide v7

    iget v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->height:I

    int-to-double v9, v2

    mul-double/2addr v7, v9

    iget-wide v9, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeFracY:D

    add-double/2addr v7, v9

    .line 287
    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    long-to-int v2, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    long-to-int v9, v9

    .line 288
    int-to-double v10, v2

    sub-double/2addr v5, v10

    iput-wide v5, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeFracX:D

    int-to-double v5, v9

    sub-double/2addr v7, v5

    iput-wide v7, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeFracY:D

    .line 289
    iget-object v5, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    invoke-virtual {v5, v2, v9}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->move(II)Z

    move-result v2

    if-nez v2, :cond_3

    .line 290
    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    invoke-virtual {v2}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->close()V

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    .line 291
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->addCursor()V

    .line 292
    const-string v2, "NATIVE_LOST_SWITCHED_TO_SEMANTIC_FALLBACK"

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    :cond_3
    iput v3, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    iput v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    .line 296
    iget-object v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    if-nez v1, :cond_5

    .line 297
    iget-object v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;->invalidate()V

    .line 298
    :cond_4
    iget-object v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->node:Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    invoke-virtual {v1}, Lcom/jmgo/setting/recovery/GmhNativePointer;->rate()F

    move-result v1

    const v2, 0x3f333333    # 0.7f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5

    iget-object v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->node:Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;

    iget v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    float-to-int v2, v2

    iget v3, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    float-to-int v3, v3

    invoke-virtual {v1, v2, v3}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->hover(II)V

    .line 300
    :cond_5
    iget v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->packets:I

    rem-int/lit16 v1, v1, 0xf0

    if-nez v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MOVE packets="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->packets:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " rate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    invoke-virtual {v2}, Lcom/jmgo/setting/recovery/GmhNativePointer;->rate()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " gain="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    .line 301
    invoke-virtual {v2}, Lcom/jmgo/setting/recovery/GmhNativePointer;->gain()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " gravity="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    invoke-virtual {v2}, Lcom/jmgo/setting/recovery/GmhNativePointer;->gravity()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " x="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " y="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 300
    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    :cond_6
    return-void

    .line 275
    :cond_7
    :goto_0
    return-void
.end method

.method public static requestSystemRecents()Z
    .locals 5

    .line 61
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 62
    const/4 v1, 0x0

    const-string v2, "JMGO_V68_AIRMOUSE"

    if-nez v0, :cond_0

    const-string v0, "RECENTS_A11Y_NOT_BOUND"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 64
    :cond_0
    const/4 v3, 0x3

    :try_start_0
    invoke-virtual {v0, v3}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    move-result v0

    .line 65
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RECENTS_ANDROID_GLOBAL_ACTION_RESULT="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    return v0

    .line 67
    :catch_0
    move-exception v0

    .line 68
    const-string v3, "RECENTS_ANDROID_GLOBAL_ACTION_ERROR"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    return v1
.end method

.method private static s16([BI)I
    .locals 1

    .line 273
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    int-to-short p0, p0

    return p0
.end method

.method private sampleCalibration(III)V
    .locals 5

    .line 140
    iget v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->captureStep:I

    .line 141
    if-gez v0, :cond_0

    return-void

    .line 142
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->captureStarted:J

    sub-long/2addr v1, v3

    .line 143
    const-wide/16 v3, 0x15e

    cmp-long v3, v1, v3

    if-ltz v3, :cond_6

    const-wide/16 v3, 0x802

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    goto :goto_1

    .line 144
    :cond_1
    int-to-float p1, p1

    mul-float v1, p1, p1

    int-to-float p2, p2

    mul-float v2, p2, p2

    add-float/2addr v1, v2

    int-to-float p3, p3

    mul-float v2, p3, p3

    add-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 145
    if-nez v0, :cond_2

    const/high16 v2, 0x43340000    # 180.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_2

    return-void

    .line 146
    :cond_2
    if-eqz v0, :cond_3

    const/high16 v2, 0x42f00000    # 120.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_3

    return-void

    .line 147
    :cond_3
    const/4 v1, 0x3

    new-array v2, v1, [F

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 p1, 0x1

    aput p2, v2, p1

    const/4 p2, 0x2

    aput p3, v2, p2

    .line 148
    nop

    :goto_0
    if-ge v3, v1, :cond_4

    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->sum:[[F

    aget-object p2, p2, v0

    aget p3, p2, v3

    aget v4, v2, v3

    add-float/2addr p3, v4

    aput p3, p2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 149
    :cond_4
    iget p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->count:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->count:I

    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calCount:[I

    iget p3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->count:I

    aput p3, p2, v0

    .line 150
    if-eqz v0, :cond_5

    iget p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->validTurn:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->validTurn:I

    .line 151
    :cond_5
    return-void

    .line 143
    :cond_6
    :goto_1
    return-void
.end method

.method public static saveManual(Landroid/content/Context;)V
    .locals 7

    .line 122
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    .line 123
    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-eqz v1, :cond_2

    .line 124
    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->getMean(I)[F

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->getMean(I)[F

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {v0, v4}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->getMean(I)[F

    move-result-object v4

    .line 125
    nop

    :goto_0
    const/4 v5, 0x3

    if-ge v1, v5, :cond_0

    aget v5, v3, v1

    aget v6, v2, v1

    sub-float/2addr v5, v6

    aput v5, v3, v1

    aget v5, v4, v1

    aget v6, v2, v1

    sub-float/2addr v5, v6

    aput v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 126
    :cond_0
    invoke-static {v2, v3, v4}, Lcom/jmgo/setting/recovery/GyroCalibration;->fit([F[F[F)Lcom/jmgo/setting/recovery/GyroCalibration;

    move-result-object v1

    .line 127
    if-eqz v1, :cond_1

    .line 128
    invoke-virtual {v1, p0}, Lcom/jmgo/setting/recovery/GyroCalibration;->save(Landroid/content/Context;)V

    .line 129
    const-string p0, "JMGO_V68_AIRMOUSE"

    const-string v1, "MANUAL_CAL_SAVED"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    const-string p0, "CAL_COMPLETE"

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    .line 131
    return-void

    .line 127
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s15:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 123
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "No manual session"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static serviceConnected(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 1

    .line 52
    sput-object p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->service:Landroid/accessibilityservice/AccessibilityService;

    const-string p0, "JMGO_V68_AIRMOUSE"

    const-string v0, "A11Y_BOUND"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    return-void
.end method

.method public static serviceDestroyed(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 1

    .line 55
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->service:Landroid/accessibilityservice/AccessibilityService;

    if-ne v0, p0, :cond_1

    sget-object p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    if-eqz p0, :cond_0

    sget-object p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v0, "SERVICE_DESTROY"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    :cond_0
    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 56
    :cond_1
    return-void
.end method

.method public static setCalibrationListener(Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;)V
    .locals 1

    .line 96
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    iget-boolean v0, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    iput-object p0, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->listener:Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;

    :cond_0
    return-void
.end method

.method public static speedChanged(Landroid/content/Context;)V
    .locals 3

    .line 88
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    iget-object v0, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    iget-object v0, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    invoke-static {p0}, Lcom/jmgo/setting/recovery/AirMouseSettings;->getGain(Landroid/content/Context;)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/jmgo/setting/recovery/GmhNativePointer;->setSensitivity(D)V

    .line 89
    :cond_0
    return-void
.end method

.method private start()V
    .locals 11

    .line 174
    const-string v0, "cursor_y"

    const-string v1, "cursor_x"

    const-string v2, "JMGO_V68_AIRMOUSE"

    :try_start_0
    iget-boolean v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    const/4 v4, 0x0

    if-nez v3, :cond_3

    .line 175
    iget-object v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v3}, Lcom/jmgo/setting/recovery/GyroCalibration;->load(Landroid/content/Context;)Lcom/jmgo/setting/recovery/GyroCalibration;

    move-result-object v3

    .line 176
    if-nez v3, :cond_0

    const-string v0, "NO_CALIBRATION"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "NO_CAL"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    return-void

    .line 177
    :cond_0
    new-instance v5, Lcom/jmgo/setting/recovery/GmhNativePointer;

    invoke-direct {v5, v3}, Lcom/jmgo/setting/recovery/GmhNativePointer;-><init>(Lcom/jmgo/setting/recovery/GyroCalibration;)V

    iput-object v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    .line 178
    new-instance v3, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v3, v5}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-object v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->node:Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;

    .line 179
    iget-object v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    const-string v5, "jmgo_airmouse_integrated_v1"

    invoke-virtual {v3, v5, v4}, Landroid/accessibilityservice/AccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 180
    iget-object v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    const/high16 v6, 0x3f000000    # 0.5f

    invoke-interface {v3, v1, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v7

    float-to-double v7, v7

    invoke-interface {v3, v0, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v9

    float-to-double v9, v9

    invoke-virtual {v5, v7, v8, v9, v10}, Lcom/jmgo/setting/recovery/GmhNativePointer;->setPosition(DD)V

    .line 181
    iget-object v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    iget-object v7, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v7}, Lcom/jmgo/setting/recovery/AirMouseSettings;->getGain(Landroid/content/Context;)D

    move-result-wide v7

    invoke-virtual {v5, v7, v8}, Lcom/jmgo/setting/recovery/GmhNativePointer;->setSensitivity(D)V

    .line 182
    new-instance v5, Landroid/util/DisplayMetrics;

    invoke-direct {v5}, Landroid/util/DisplayMetrics;-><init>()V

    .line 183
    iget-object v7, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->wm:Landroid/view/WindowManager;

    invoke-interface {v7}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 184
    iget v7, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v7, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->width:I

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->height:I

    .line 185
    invoke-static {}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->open()Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    move-result-object v5

    iput-object v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    .line 186
    iget-object v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    if-nez v5, :cond_1

    .line 189
    iget-object v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    new-instance v7, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)V

    invoke-static {v5, v7}, Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher;->launch(Landroid/content/Context;Lcom/jmgo/setting/recovery/AirMouseSystemApiLauncher$Result;)V

    .line 195
    :cond_1
    iget-object v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    if-eqz v5, :cond_2

    .line 199
    invoke-interface {v3, v1, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iget v5, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->width:I

    int-to-float v5, v5

    mul-float/2addr v1, v5

    iput v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    .line 200
    invoke-interface {v3, v0, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iget v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->height:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    .line 201
    const-string v0, "REAL_SOURCE_MOUSE_BACKEND_ACTIVE"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 203
    :cond_2
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->addCursor()V

    const-string v0, "TV_SEMANTIC_FALLBACK_ACTIVE"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    const-string v1, "bluetooth"

    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothManager;

    .line 207
    const/4 v1, 0x0

    if-nez v0, :cond_4

    move-object v0, v1

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 208
    :goto_1
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_3

    .line 209
    :cond_5
    nop

    .line 210
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    .line 211
    const-string v5, "JMGO Controller"

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    move-object v1, v3

    .line 212
    :cond_7
    if-nez v1, :cond_8

    const-string v0, "REMOTE_MISSING"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    return-void

    .line 213
    :cond_8
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->cb:Landroid/bluetooth/BluetoothGattCallback;

    const/4 v5, 0x2

    invoke-virtual {v1, v0, v4, v3, v5}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->gatt:Landroid/bluetooth/BluetoothGatt;

    .line 214
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_9

    const-string v0, "CONNECT_NULL"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    return-void

    .line 215
    :cond_9
    new-instance v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->watchdog:Ljava/lang/Runnable;

    .line 216
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->watchdog:Ljava/lang/Runnable;

    iget-boolean v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-eqz v3, :cond_a

    const-wide/32 v3, 0x1adb0

    goto :goto_2

    :cond_a
    const-wide/32 v3, 0xafc8

    :goto_2
    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "START calibration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    goto :goto_4

    .line 208
    :cond_b
    :goto_3
    const-string v0, "BT_OFF"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 218
    :catchall_0
    move-exception v0

    const-string v1, "START_ERROR"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "START_EXCEPTION"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    .line 219
    :goto_4
    return-void
.end method

.method public static declared-synchronized startCalibration(Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;)Z
    .locals 4

    const-class v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    monitor-enter v0

    .line 92
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    if-nez v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->service:Landroid/accessibilityservice/AccessibilityService;

    if-nez v1, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    new-instance v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    sget-object v2, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->service:Landroid/accessibilityservice/AccessibilityService;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;-><init>(Landroid/accessibilityservice/AccessibilityService;Z)V

    sput-object v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    .line 94
    sget-object v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    iput-object p0, v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->listener:Lcom/jmgo/setting/recovery/AirMouseIntegrated$CalibrationListener;

    sget-object p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v3

    .line 92
    :cond_1
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 91
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private declared-synchronized stop(Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    .line 365
    :try_start_0
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stopping:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 366
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    .line 367
    const-string v1, "JMGO_V68_AIRMOUSE"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "STOP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " packets="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->packets:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->watchdog:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 369
    :cond_1
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    :try_start_1
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    invoke-interface {p1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    :try_start_2
    iput-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    .line 370
    :cond_2
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->close()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    .line 371
    :cond_3
    iput-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->node:Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;

    .line 372
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    if-eqz p1, :cond_4

    .line 373
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->host:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "jmgo_airmouse_integrated_v1"

    invoke-virtual {p1, v2, v0}, Landroid/accessibilityservice/AccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "cursor_x"

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->px:F

    iget v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->width:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 374
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "cursor_y"

    iget v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->py:F

    iget v3, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->height:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 375
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/GmhNativePointer;->close()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->algorithm:Lcom/jmgo/setting/recovery/GmhNativePointer;

    .line 377
    :cond_4
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz p1, :cond_6

    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->streaming:Z

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->command:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz p1, :cond_6

    .line 378
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stopping:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 380
    :try_start_3
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->command:Landroid/bluetooth/BluetoothGattCharacteristic;

    const/4 v0, 0x2

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    .line 381
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->gatt:Landroid/bluetooth/BluetoothGatt;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->command:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 382
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->h:Landroid/os/Handler;

    new-instance v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)V

    const-wide/16 v1, 0x708

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return-void

    .line 384
    :catchall_1
    move-exception p1

    :try_start_4
    const-string v0, "JMGO_V68_AIRMOUSE"

    const-string v1, "STOP_WRITE_FAILED"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5
    nop

    .line 386
    :cond_6
    const-string p1, "STOP_NO_STREAM"

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->close(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 387
    monitor-exit p0

    return-void

    .line 365
    :cond_7
    :goto_1
    monitor-exit p0

    return-void

    .line 364
    :catchall_2
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p1

    nop

    :array_0
    .array-data 1
        0x6at
        0x0t
    .end array-data
.end method

.method public static declared-synchronized toggle(Landroid/content/Context;)Z
    .locals 5

    const-class v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    sget-object p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "USER_TOGGLE"

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v2

    .line 74
    :cond_0
    :try_start_1
    sget-object v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->service:Landroid/accessibilityservice/AccessibilityService;

    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 75
    const-string v1, "JMGO_V68_AIRMOUSE"

    const-string v4, "TOGGLE_REJECTED_A11Y_UNAVAILABLE"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s16:Ljava/lang/String;

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    monitor-exit v0

    return v3

    .line 79
    :cond_1
    :try_start_2
    new-instance p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    sget-object v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {p0, v1, v3}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;-><init>(Landroid/accessibilityservice/AccessibilityService;Z)V

    sput-object p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    .line 80
    sget-object p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->current:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->start()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 81
    monitor-exit v0

    return v2

    .line 72
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private tryNativeAttach(I)V
    .locals 4

    .line 221
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-eqz v0, :cond_0

    goto :goto_2

    .line 222
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/AirMouseNativeBridge;->open()Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    move-result-object v0

    .line 223
    const-string v1, "JMGO_V68_AIRMOUSE"

    if-nez v0, :cond_2

    .line 224
    const/16 v0, 0xe

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->h:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;I)V

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 225
    :cond_1
    const-string p1, "NATIVE_HELPER_CONNECT_TIMEOUT_FALLBACK"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    :goto_0
    return-void

    .line 228
    :cond_2
    iput-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    .line 229
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    if-eqz p1, :cond_3

    .line 230
    :try_start_0
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->wm:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const-string v0, "CURSOR_REMOVE_FAILED"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 231
    :goto_1
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->pointer:Lcom/jmgo/setting/recovery/AirMouseIntegrated$Pointer;

    .line 233
    :cond_3
    const-string p1, "AUTO_NATIVE_HID_ACTIVE"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    return-void

    .line 221
    :cond_4
    :goto_2
    return-void
.end method


# virtual methods
.method synthetic lambda$start$1$com-jmgo-setting-recovery-AirMouseIntegrated(Z)V
    .locals 1

    .line 190
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->active:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->calibrating:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->nativeMouse:Lcom/jmgo/setting/recovery/AirMouseNativeBridge;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 191
    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->tryNativeAttach(I)V

    goto :goto_0

    .line 192
    :cond_1
    const-string p1, "JMGO_V68_AIRMOUSE"

    const-string v0, "OEM_HID_BOOTSTRAP_UNAVAILABLE"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    :goto_0
    return-void

    .line 190
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$start$2$com-jmgo-setting-recovery-AirMouseIntegrated()V
    .locals 1

    .line 215
    const-string v0, "CONNECTION_TIMEOUT"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->stop(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$stop$4$com-jmgo-setting-recovery-AirMouseIntegrated()V
    .locals 1

    .line 382
    const-string v0, "STOP_ACK_TIMEOUT"

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->close(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$tryNativeAttach$3$com-jmgo-setting-recovery-AirMouseIntegrated(I)V
    .locals 0

    .line 224
    add-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->tryNativeAttach(I)V

    return-void
.end method
