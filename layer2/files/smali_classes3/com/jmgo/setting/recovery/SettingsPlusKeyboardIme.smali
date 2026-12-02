.class public final Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;
.super Landroid/inputmethodservice/InputMethodService;
.source "SettingsPlusKeyboardIme.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;,
        Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;,
        Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0xab237e

.field private static final BACKGROUND:I = -0xe4e0df

.field private static final EN:[Ljava/lang/String;

.field private static final EN_HINTS:[[Ljava/lang/String;

.field private static final FOCUS:I = -0xa49995

.field private static final KEY:I = -0xc5bfbc

.field private static final OUTLINE:I = -0x3a2714

.field private static final REPEAT_DELAY_MS:I = 0x1ae

.field private static final REPEAT_STEP_MS:I = 0x7d

.field private static final RU:[Ljava/lang/String;

.field private static final RU_HINTS:[[Ljava/lang/String;

.field private static final SECONDARY:I = -0x47383c

.field private static final SYMBOLS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "JMGO_SETTINGS_IME"

.field private static final TEXT:I = -0xa080b

.field private static foreground:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;


# instance fields
.field private final alternates:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private centerHeld:Z

.field private centerTarget:Landroid/view/View;

.field private centerWasLong:Z

.field private editorGeneration:I

.field private frame:Landroid/widget/LinearLayout;

.field private keys:Landroid/widget/LinearLayout;

.field private lastReceived:Ljava/lang/String;

.field private final longPressMs:I

.field private longPressTask:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;

.field private message:Landroid/widget/TextView;

.field private final navigation:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private password:Z

.field private qrBackConsumed:Z

.field private qrOpen:Z

.field private repeatJob:Ljava/lang/Runnable;

.field private repeatTarget:Landroid/view/View;

.field private final repeatableActions:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private ru:Z

.field private selectionCol:I

.field private selectionRow:I

.field private shift:Z

.field private spaceLabel:Landroid/widget/TextView;

.field private speech:Landroid/speech/SpeechRecognizer;

.field private symbolPopup:Landroid/widget/PopupWindow;

.field private symbols:Z

.field private transfer:Lcom/jmgo/setting/recovery/PhoneTransferServer;

.field private voiceActive:Z


# direct methods
.method public static synthetic $r8$lambda$CASUt1D7shI8JHGyRk3G1FfhErg(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dismissSymbolPreview()V

    return-void
.end method

.method public static synthetic $r8$lambda$KPivJ_RlTVYEoIojqOe3IJpdoYc(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->erase()V

    return-void
.end method

.method public static synthetic $r8$lambda$KtKaoerFLJ2HuKeQ5Uv1t5m8vcI(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->switchLanguage()V

    return-void
.end method

.method public static synthetic $r8$lambda$_lHPgrrz6IT-0_QQWi2pQADeW1I(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->startVoice()V

    return-void
.end method

.method public static synthetic $r8$lambda$dL-lSrnNAJgiOhIs8VeZyK2WRpE(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->voice()V

    return-void
.end method

.method public static synthetic $r8$lambda$sKs197QXSkksdPCevRjDytxoWkM(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->enter()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 12

    .line 63
    const-string v0, "\u0424 \u042b \u0412 \u0410 \u041f \u0420 \u041e \u041b \u0414 \u0416 \u042d"

    const-string v1, "\u042f \u0427 \u0421 \u041c \u0418 \u0422 \u042c \u0411 \u042e"

    const-string v2, "\u0419 \u0426 \u0423 \u041a \u0415 \u041d \u0413 \u0428 \u0429 \u0417 \u0425"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->RU:[Ljava/lang/String;

    .line 68
    const-string v0, "A S D F G H J K L"

    const-string v1, "Z X C V B N M"

    const-string v2, "Q W E R T Y U I O P"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->EN:[Ljava/lang/String;

    .line 75
    const-string v10, "}"

    const-string v11, "\u00b0"

    const-string v1, "%"

    const-string v2, "\\"

    const-string v3, "|"

    const-string v4, "="

    const-string v5, "["

    const-string v6, "]"

    const-string v7, "<"

    const-string v8, ">"

    const-string v9, "{"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    const-string v10, "/"

    const-string v11, "~"

    const-string v1, "@"

    const-string v2, "#"

    const-string v3, "\u20bd"

    const-string v4, "-"

    const-string v5, "&"

    const-string v6, "-"

    const-string v7, "+"

    const-string v8, "("

    const-string v9, ")"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v1

    const-string v9, "\\"

    const-string v10, "%"

    const-string v2, "*"

    const-string v3, "\""

    const-string v4, "\'"

    const-string v5, ":"

    const-string v6, ";"

    const-string v7, "!"

    const-string v8, "?"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->RU_HINTS:[[Ljava/lang/String;

    .line 82
    const-string v9, "{"

    const-string v10, "}"

    const-string v1, "%"

    const-string v2, "\\"

    const-string v3, "|"

    const-string v4, "="

    const-string v5, "["

    const-string v6, "]"

    const-string v7, "<"

    const-string v8, ">"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    const-string v8, "("

    const-string v9, ")"

    const-string v1, "@"

    const-string v2, "#"

    const-string v3, "\u20bd"

    const-string v4, "-"

    const-string v5, "&"

    const-string v6, "-"

    const-string v7, "+"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    const-string v8, "?"

    const-string v9, "\\"

    const-string v2, "*"

    const-string v3, "\""

    const-string v4, "\'"

    const-string v5, ":"

    const-string v6, ";"

    const-string v7, "!"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->EN_HINTS:[[Ljava/lang/String;

    .line 87
    const-string v0, "- _ = + [ ] { } / \\"

    const-string v1, ": ; \" \' , ? < > ~"

    const-string v2, "! @ # $ % ^ & * ( )"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->SYMBOLS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 58
    invoke-direct {p0}, Landroid/inputmethodservice/InputMethodService;-><init>()V

    .line 92
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->main:Landroid/os/Handler;

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    .line 96
    const/4 v0, 0x2

    iput v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    const/4 v0, 0x4

    iput v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    .line 99
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->alternates:Ljava/util/IdentityHashMap;

    .line 100
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatableActions:Ljava/util/IdentityHashMap;

    .line 107
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->voiceActive:Z

    .line 108
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerHeld:Z

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerWasLong:Z

    .line 111
    const/16 v1, 0x1fe

    iput v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->longPressMs:I

    .line 112
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    invoke-static {}, Lcom/jmgo/setting/plus/Plus;->isRu()Z

    move-result v1

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    const/4 v1, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->shift:Z

    .line 113
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->password:Z

    .line 115
    const-string v1, ""

    iput-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->lastReceived:Ljava/lang/String;

    .line 116
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrOpen:Z

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrBackConsumed:Z

    .line 118
    iput v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->editorGeneration:I

    return-void
.end method

.method static synthetic access$000(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;II)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;F)I
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    return-void
.end method

.method static synthetic access$1100(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Ljava/lang/String;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->lastReceived:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->lastReceived:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->password:Z

    return p0
.end method

.method static synthetic access$1402(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Z)Z
    .locals 0

    .line 58
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->voiceActive:Z

    return p1
.end method

.method static synthetic access$1500(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->updateSpaceStatus()V

    return-void
.end method

.method static synthetic access$1600(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopVoice()V

    return-void
.end method

.method static synthetic access$200(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Landroid/view/View;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatTarget:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrOpen:Z

    return p0
.end method

.method static synthetic access$400(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)I
    .locals 0

    .line 58
    iget p0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->editorGeneration:I

    return p0
.end method

.method static synthetic access$500(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopRepeat()V

    return-void
.end method

.method static synthetic access$600(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Ljava/util/IdentityHashMap;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatableActions:Ljava/util/IdentityHashMap;

    return-object p0
.end method

.method static synthetic access$700(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Landroid/os/Handler;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$800(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)Lcom/jmgo/setting/recovery/PhoneTransferServer;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->transfer:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    return-object p0
.end method

.method static synthetic access$900(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    return-void
.end method

.method private background(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 123
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 124
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 125
    if-eqz p2, :cond_0

    const p1, 0x3fa66666    # 1.3f

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 126
    :cond_0
    return-object v0
.end method

.method private beginRepeat(Landroid/view/View;)V
    .locals 3

    .line 340
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopRepeat()V

    .line 341
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatableActions:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 342
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrOpen:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 343
    :cond_0
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatTarget:Landroid/view/View;

    .line 344
    iget v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->editorGeneration:I

    .line 345
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 346
    const-string v0, "JMGO_SETTINGS_IME"

    const-string v2, "HOLD_START"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;

    invoke-direct {v0, p0, p1, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$1;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Landroid/view/View;I)V

    .line 358
    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatJob:Ljava/lang/Runnable;

    .line 359
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->main:Landroid/os/Handler;

    const-wide/16 v1, 0x1ae

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 360
    return-void

    .line 342
    :cond_1
    :goto_0
    return-void
.end method

.method private bindRepeat(Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatableActions:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    new-instance p2, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 380
    return-void
.end method

.method private cancelCenter()V
    .locals 2

    .line 382
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopRepeat()V

    .line 383
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->longPressTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->longPressTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 384
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->longPressTask:Ljava/lang/Runnable;

    .line 385
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerHeld:Z

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerWasLong:Z

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerTarget:Landroid/view/View;

    .line 386
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dismissSymbolPreview()V

    .line 387
    return-void
.end method

.method private closeQr()V
    .locals 1

    .line 935
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopRepeat()V

    .line 936
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrOpen:Z

    .line 937
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->transfer:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->transfer:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->transfer:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    .line 938
    :cond_0
    return-void
.end method

.method private dismissSymbolPreview()V
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbolPopup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 407
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbolPopup:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 408
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbolPopup:Landroid/widget/PopupWindow;

    .line 410
    :cond_0
    return-void
.end method

.method private dispatchRemote(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 466
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isSelect(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 467
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->remoteCenterDown(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 468
    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_1

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->remoteCenterUp()Z

    move-result p1

    return p1

    .line 469
    :cond_1
    return v1

    .line 471
    :cond_2
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isArrow(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 472
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_3

    .line 473
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->cancelCenter()V

    .line 474
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->handleRemote(I)Z

    move-result p1

    return p1

    .line 476
    :cond_3
    return v1

    .line 478
    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method private dp(F)I
    .locals 1

    .line 121
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr v0, p1

    float-to-int p1, v0

    return p1
.end method

.method private enter()V
    .locals 5

    .line 603
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 604
    if-nez v0, :cond_0

    return-void

    .line 605
    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v1

    .line 606
    const/4 v2, 0x1

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    .line 607
    :cond_1
    iget v1, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    and-int/lit16 v1, v1, 0xff

    .line 608
    :goto_0
    if-eq v1, v2, :cond_2

    if-eqz v1, :cond_2

    .line 609
    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->performEditorAction(I)Z

    goto :goto_1

    .line 611
    :cond_2
    new-instance v1, Landroid/view/KeyEvent;

    const/4 v3, 0x0

    const/16 v4, 0x42

    invoke-direct {v1, v3, v4}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 612
    new-instance v1, Landroid/view/KeyEvent;

    invoke-direct {v1, v2, v4}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 614
    :goto_1
    return-void
.end method

.method private erase()V
    .locals 4

    .line 596
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 597
    if-nez v0, :cond_0

    return-void

    .line 598
    :cond_0
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/inputmethod/InputConnection;->getSelectedText(I)Ljava/lang/CharSequence;

    move-result-object v2

    .line 599
    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_1

    const-string v1, ""

    invoke-interface {v0, v1, v3}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    goto :goto_0

    .line 600
    :cond_1
    invoke-interface {v0, v3, v1}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    .line 601
    :goto_0
    return-void
.end method

.method private focusGrid(Landroid/view/View;II)V
    .locals 2

    .line 515
    nop

    :goto_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gt v0, p2, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 516
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 517
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt v1, p3, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 518
    :cond_1
    invoke-virtual {v0, p3, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 519
    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 526
    return-void
.end method

.method private handleRemote(I)Z
    .locals 12

    .line 481
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isArrow(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-static {p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isSelect(I)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 482
    :cond_0
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrOpen:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 485
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isSelect(I)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    .line 486
    :cond_1
    return v2

    .line 488
    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    .line 489
    :cond_3
    iget v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    iget-object v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    .line 490
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    iget v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 491
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    return v1

    .line 492
    :cond_4
    iget v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    .line 493
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isSelect(I)Z

    move-result v3

    if-eqz v3, :cond_5

    return v2

    .line 494
    :cond_5
    iget v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    iget v4, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    .line 495
    const/16 v5, 0x15

    if-ne p1, v5, :cond_6

    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    .line 496
    :cond_6
    const/16 v5, 0x16

    if-ne p1, v5, :cond_7

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 497
    :cond_7
    const/16 v5, 0x13

    if-ne p1, v5, :cond_8

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    .line 498
    :cond_8
    const/16 v5, 0x14

    if-ne p1, v5, :cond_9

    add-int/lit8 v3, v3, 0x1

    .line 499
    :cond_9
    :goto_0
    if-ltz v3, :cond_b

    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_b

    .line 500
    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    .line 501
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_b

    .line 502
    iget v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    if-eq v3, v6, :cond_a

    .line 503
    iget v4, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    int-to-double v6, v4

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    add-double/2addr v6, v8

    .line 504
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v4

    int-to-double v10, v4

    mul-double/2addr v6, v10

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-double v10, v0

    div-double/2addr v6, v10

    sub-double/2addr v6, v8

    .line 503
    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v4, v6

    .line 506
    :cond_a
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 507
    iput v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    iput v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    .line 510
    :cond_b
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->highlightSelection()V

    .line 511
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "REMOTE_DPAD code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " row="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " col="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JMGO_SETTINGS_IME"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    return v2
.end method

.method private highlightSelection()V
    .locals 8

    .line 306
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 307
    iget-object v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 308
    move v3, v0

    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_7

    .line 309
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 310
    iget v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    if-ne v1, v5, :cond_0

    iget v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    if-ne v3, v5, :cond_0

    const/4 v5, 0x1

    goto :goto_2

    :cond_0
    move v5, v0

    .line 311
    :goto_2
    instance-of v6, v4, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;

    if-eqz v6, :cond_1

    .line 312
    check-cast v4, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;->select(Z)V

    goto :goto_5

    .line 313
    :cond_1
    instance-of v6, v4, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;

    if-eqz v6, :cond_2

    .line 314
    check-cast v4, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;->select(Z)V

    goto :goto_5

    .line 315
    :cond_2
    instance-of v6, v4, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;

    if-eqz v6, :cond_3

    .line 316
    check-cast v4, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->select(Z)V

    goto :goto_5

    .line 317
    :cond_3
    instance-of v6, v4, Landroid/widget/TextView;

    if-eqz v6, :cond_6

    .line 318
    move-object v6, v4

    check-cast v6, Landroid/widget/TextView;

    .line 319
    if-eqz v5, :cond_4

    const v7, -0xa49995

    goto :goto_3

    :cond_4
    const v7, -0xc5bfbc

    .line 320
    :goto_3
    if-eqz v5, :cond_5

    const v5, -0x3a2714

    goto :goto_4

    :cond_5
    move v5, v0

    .line 319
    :goto_4
    invoke-direct {p0, v7, v5}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 321
    const v4, -0xa080b

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 308
    :cond_6
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 306
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 325
    :cond_8
    return-void
.end method

.method private insert(Ljava/lang/String;)V
    .locals 2

    .line 589
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 590
    if-nez v0, :cond_0

    return-void

    .line 591
    :cond_0
    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->shift:Z

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 592
    :goto_0
    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 593
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->shift:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->shift:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    .line 594
    :cond_2
    return-void
.end method

.method private insertExact(Ljava/lang/String;)V
    .locals 2

    .line 585
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 586
    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 587
    :cond_0
    return-void
.end method

.method private static isArrow(I)Z
    .locals 1

    .line 226
    const/16 v0, 0x15

    if-eq p0, v0, :cond_1

    const/16 v0, 0x16

    if-eq p0, v0, :cond_1

    const/16 v0, 0x13

    if-eq p0, v0, :cond_1

    const/16 v0, 0x14

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static isSelect(I)Z
    .locals 1

    .line 232
    const/16 v0, 0x17

    if-eq p0, v0, :cond_1

    const/16 v0, 0x42

    if-eq p0, v0, :cond_1

    const/16 v0, 0xa0

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static synthetic lambda$render$10([Ljava/lang/Runnable;ILandroid/view/View;)V
    .locals 0

    .line 709
    aget-object p0, p0, p1

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$row$5([Ljava/lang/Runnable;ILandroid/view/View;)V
    .locals 0

    .line 570
    aget-object p0, p0, p1

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private longSymbol(Landroid/view/View;)V
    .locals 2

    .line 412
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerHeld:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerTarget:Landroid/view/View;

    if-ne v0, p1, :cond_2

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerWasLong:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 413
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->alternates:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 414
    if-nez v0, :cond_1

    return-void

    .line 415
    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerWasLong:Z

    .line 416
    invoke-direct {p0, p1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->previewSymbol(Landroid/view/View;Ljava/lang/String;)V

    .line 417
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "REMOTE_LONG_SYMBOL_READY "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JMGO_SETTINGS_IME"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    return-void

    .line 412
    :cond_2
    :goto_0
    return-void
.end method

.method private moveCaret(I)V
    .locals 7

    .line 792
    const-string v0, "JMGO_SETTINGS_IME"

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 793
    if-nez v1, :cond_0

    return-void

    .line 794
    :cond_0
    nop

    .line 796
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Landroid/view/inputmethod/ExtractedTextRequest;

    invoke-direct {v3}, Landroid/view/inputmethod/ExtractedTextRequest;-><init>()V

    invoke-interface {v1, v3, v2}, Landroid/view/inputmethod/InputConnection;->getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;

    move-result-object v3

    .line 797
    if-eqz v3, :cond_4

    iget v4, v3, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    if-ltz v4, :cond_4

    iget v4, v3, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    if-ltz v4, :cond_4

    .line 798
    if-gez p1, :cond_1

    .line 799
    iget v4, v3, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    iget v5, v3, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    goto :goto_0

    .line 800
    :cond_1
    iget v4, v3, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    iget v5, v3, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 801
    :goto_0
    iget v5, v3, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    iget v6, v3, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    if-ne v5, v6, :cond_2

    add-int/2addr v4, p1

    .line 802
    :cond_2
    iget-object v5, v3, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    if-nez v5, :cond_3

    const v3, 0x7fffffff

    goto :goto_1

    .line 803
    :cond_3
    iget v5, v3, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    iget-object v3, v3, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    add-int/2addr v5, v3

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 804
    :goto_1
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 805
    invoke-interface {v1, v3, v3}, Landroid/view/inputmethod/InputConnection;->setSelection(II)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 807
    :cond_4
    move v3, v2

    :goto_2
    goto :goto_3

    :catchall_0
    move-exception v3

    const-string v4, "CARET_SELECTION_FALLBACK"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v3, v2

    .line 808
    :goto_3
    if-nez v3, :cond_6

    .line 809
    if-gez p1, :cond_5

    const/16 v4, 0x15

    goto :goto_4

    :cond_5
    const/16 v4, 0x16

    .line 810
    :goto_4
    new-instance v5, Landroid/view/KeyEvent;

    invoke-direct {v5, v2, v4}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v1, v5}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 811
    new-instance v2, Landroid/view/KeyEvent;

    const/4 v5, 0x1

    invoke-direct {v2, v5, v4}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-interface {v1, v2}, Landroid/view/inputmethod/InputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    .line 813
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CARET_MOVE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " selected="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 814
    return-void
.end method

.method private notice(Ljava/lang/String;)V
    .locals 2

    .line 786
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 787
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 788
    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "JMGO_SETTINGS_IME"

    const-string v1, "IME_NOTICE_FAILED"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 790
    :cond_0
    :goto_0
    return-void
.end method

.method private openQr(Z)V
    .locals 16

    .line 828
    move-object/from16 v1, p0

    const-string v0, "sans-serif-medium"

    const-string v2, "JMGO_SETTINGS_IME"

    iget-boolean v3, v1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->password:Z

    if-eqz v3, :cond_0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s642:Ljava/lang/String;

    invoke-direct {v1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V

    return-void

    .line 829
    :cond_0
    iget-object v3, v1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->transfer:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    if-eqz v3, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    .line 830
    :cond_1
    iget v3, v1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->editorGeneration:I

    .line 832
    :try_start_0
    new-instance v4, Lcom/jmgo/setting/recovery/PhoneTransferServer;

    invoke-direct {v4, v1}, Lcom/jmgo/setting/recovery/PhoneTransferServer;-><init>(Landroid/content/Context;)V

    .line 833
    iput-object v4, v1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->transfer:Lcom/jmgo/setting/recovery/PhoneTransferServer;

    const-string v5, ""

    iput-object v5, v1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->lastReceived:Ljava/lang/String;

    const/4 v5, 0x1

    iput-boolean v5, v1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrOpen:Z

    .line 834
    const/high16 v6, 0x430a0000    # 138.0f

    invoke-direct {v1, v6}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v6

    .line 837
    new-instance v12, Ljava/util/EnumMap;

    const-class v7, Lcom/google/zxing/EncodeHintType;

    invoke-direct {v12, v7}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 839
    sget-object v7, Lcom/google/zxing/EncodeHintType;->MARGIN:Lcom/google/zxing/EncodeHintType;

    const/4 v8, 0x2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v12, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 840
    new-instance v7, Lcom/google/zxing/qrcode/QRCodeWriter;

    invoke-direct {v7}, Lcom/google/zxing/qrcode/QRCodeWriter;-><init>()V

    .line 841
    invoke-virtual {v4}, Lcom/jmgo/setting/recovery/PhoneTransferServer;->url()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    .line 840
    move v10, v6

    move v11, v6

    invoke-virtual/range {v7 .. v12}, Lcom/google/zxing/qrcode/QRCodeWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;

    move-result-object v7

    .line 842
    invoke-virtual {v7}, Lcom/google/zxing/common/BitMatrix;->getWidth()I

    move-result v8

    invoke-virtual {v7}, Lcom/google/zxing/common/BitMatrix;->getHeight()I

    move-result v9

    mul-int/2addr v8, v9

    new-array v8, v8, [I

    .line 843
    const/4 v9, 0x0

    move v10, v9

    :goto_0
    invoke-virtual {v7}, Lcom/google/zxing/common/BitMatrix;->getHeight()I

    move-result v11

    const/4 v12, -0x1

    if-ge v10, v11, :cond_4

    move v11, v9

    :goto_1
    invoke-virtual {v7}, Lcom/google/zxing/common/BitMatrix;->getWidth()I

    move-result v13

    if-ge v11, v13, :cond_3

    .line 844
    invoke-virtual {v7}, Lcom/google/zxing/common/BitMatrix;->getWidth()I

    move-result v13

    mul-int/2addr v13, v10

    add-int/2addr v13, v11

    invoke-virtual {v7, v11, v10}, Lcom/google/zxing/common/BitMatrix;->get(II)Z

    move-result v14

    if-eqz v14, :cond_2

    const/high16 v14, -0x1000000

    goto :goto_2

    :cond_2
    move v14, v12

    :goto_2
    aput v14, v8, v13

    .line 843
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 845
    :cond_4
    invoke-virtual {v7}, Lcom/google/zxing/common/BitMatrix;->getWidth()I

    move-result v10

    invoke-virtual {v7}, Lcom/google/zxing/common/BitMatrix;->getHeight()I

    move-result v7

    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v10, v7, v11}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 848
    iget-object v8, v1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v8}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 849
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 850
    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 851
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 852
    const/high16 v11, 0x40400000    # 3.0f

    invoke-direct {v1, v11}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v13

    const/high16 v14, 0x40800000    # 4.0f

    invoke-direct {v1, v14}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v15

    invoke-direct {v1, v11}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v11

    invoke-direct {v1, v14}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v14

    invoke-virtual {v8, v13, v15, v11, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 853
    iget-object v11, v1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->keys:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 856
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 857
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 858
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 859
    const/high16 v10, 0x41700000    # 15.0f

    invoke-direct {v1, v10}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v10

    const/high16 v13, 0x41100000    # 9.0f

    invoke-direct {v1, v13}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v14

    const/high16 v15, 0x41400000    # 12.0f

    invoke-direct {v1, v15}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v15

    invoke-direct {v1, v13}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v13

    invoke-virtual {v11, v10, v14, v15, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 860
    const v10, -0xc5bfbc

    invoke-direct {v1, v10, v9}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 861
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v13, v9, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 862
    const/high16 v14, 0x40e00000    # 7.0f

    invoke-direct {v1, v14}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 863
    invoke-virtual {v8, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 864
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 865
    sget-object v14, Lcom/jmgo/setting/plus/Tr;->s638:Ljava/lang/String;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 866
    const v14, -0xa080b

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 867
    const/high16 v15, 0x41880000    # 17.0f

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 868
    invoke-static {v0, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 869
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41c80000    # 25.0f

    invoke-direct {v1, v9}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v9

    invoke-direct {v15, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 870
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 871
    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s643:Ljava/lang/String;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 872
    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 873
    const/high16 v13, 0x41500000    # 13.0f

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 874
    const/16 v14, 0x13

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 875
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42280000    # 42.0f

    invoke-direct {v1, v10}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v10

    invoke-direct {v15, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 876
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 877
    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s500:Ljava/lang/String;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 878
    const v10, -0xab237e

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 879
    invoke-static {v0, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 880
    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 881
    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 882
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41b80000    # 23.0f

    invoke-direct {v1, v10}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v10

    invoke-direct {v0, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 883
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 884
    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s636:Ljava/lang/String;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 885
    const v9, -0x47383c

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 886
    const/high16 v10, 0x41200000    # 10.0f

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 887
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 888
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41600000    # 14.0f

    invoke-direct {v1, v14}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v14

    invoke-direct {v13, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 891
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 892
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 893
    const/16 v5, 0x11

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 894
    const v13, -0xc5bfbc

    const/4 v14, 0x0

    invoke-direct {v1, v13, v14}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 895
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x431d0000    # 157.0f

    invoke-direct {v1, v14}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v14

    invoke-direct {v13, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 896
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 897
    invoke-virtual {v8, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 898
    invoke-virtual {v8, v12}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 899
    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v1, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v13

    invoke-direct {v1, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v14

    invoke-direct {v1, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v15

    invoke-direct {v1, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v7

    invoke-virtual {v8, v13, v14, v15, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 900
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 901
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 902
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s270:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 903
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 904
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 905
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 906
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct {v1, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v7

    invoke-direct {v5, v12, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 907
    const-string v5, "QR_FIXED_LAYOUT heightDp=171 qrSizeDp=138 marginModules=2"

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    new-instance v5, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;

    invoke-direct {v5, v1, v4, v3, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$2;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Lcom/jmgo/setting/recovery/PhoneTransferServer;ILandroid/widget/TextView;)V

    .line 927
    iget-object v0, v1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->main:Landroid/os/Handler;

    const-wide/16 v3, 0x15e

    invoke-virtual {v0, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 932
    goto :goto_3

    .line 928
    :catchall_0
    move-exception v0

    .line 929
    const-string v3, "ime"

    const-string v4, "phone_qr"

    invoke-static {v1, v3, v4, v0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 930
    const-string v3, "PHONE_QR_FAILED"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 931
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s644:Ljava/lang/String;

    invoke-direct {v1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V

    .line 933
    :goto_3
    return-void
.end method

.method private paste()V
    .locals 3

    .line 772
    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 773
    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 774
    :goto_0
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s645:Ljava/lang/String;

    if-eqz v0, :cond_6

    :try_start_1
    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_2

    .line 775
    :cond_1
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 776
    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 777
    :cond_2
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/16 v2, 0x2000

    if-le v1, v2, :cond_3

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s646:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V

    return-void

    .line 778
    :cond_3
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v1

    .line 779
    if-eqz v1, :cond_4

    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 783
    :cond_4
    goto :goto_3

    .line 776
    :cond_5
    :goto_1
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V

    return-void

    .line 774
    :cond_6
    :goto_2
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    .line 780
    :catchall_0
    move-exception v0

    .line 781
    const-string v1, "ime"

    const-string v2, "paste"

    invoke-static {p0, v1, v2, v0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 782
    const-string v1, "JMGO_SETTINGS_IME"

    const-string v2, "PASTE_FAILED"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s647:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V

    .line 784
    :goto_3
    return-void
.end method

.method private previewSymbol(Landroid/view/View;Ljava/lang/String;)V
    .locals 6

    .line 389
    const-string v0, "JMGO_SETTINGS_IME"

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dismissSymbolPreview()V

    .line 391
    :try_start_0
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 392
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41c80000    # 25.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const v2, -0xab237e

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 393
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 394
    const v3, -0xdad1d7

    invoke-direct {p0, v3, v2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 395
    new-instance v2, Landroid/widget/PopupWindow;

    const/high16 v3, 0x42700000    # 60.0f

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v3

    const/high16 v4, 0x422c0000    # 43.0f

    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v2, v1, v3, v4, v5}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 396
    invoke-virtual {v2, v5}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    invoke-virtual {v2, v5}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 397
    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 398
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v1

    neg-int v1, v1

    const/high16 v3, 0x429c0000    # 78.0f

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v3

    neg-int v3, v3

    invoke-virtual {v2, p1, v1, v3}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    .line 399
    iput-object v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbolPopup:Landroid/widget/PopupWindow;

    .line 400
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SYMBOL_PREVIEW_OPEN "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    goto :goto_0

    .line 401
    :catchall_0
    move-exception p1

    .line 402
    const-string p2, "SYMBOL_PREVIEW_FAILED"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 404
    :goto_0
    return-void
.end method

.method private privateField(Landroid/view/inputmethod/EditorInfo;)Z
    .locals 4

    .line 616
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 617
    :cond_0
    iget v1, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit8 v1, v1, 0xf

    .line 618
    iget p1, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit16 p1, p1, 0xff0

    .line 619
    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/16 v3, 0x80

    if-eq p1, v3, :cond_2

    const/16 v3, 0x90

    if-eq p1, v3, :cond_2

    const/16 v3, 0xe0

    if-eq p1, v3, :cond_2

    :cond_1
    const/4 v3, 0x2

    if-ne v1, v3, :cond_3

    const/16 v1, 0x10

    if-ne p1, v1, :cond_3

    :cond_2
    move v0, v2

    :cond_3
    return v0
.end method

.method private remoteCenterDown(Landroid/view/KeyEvent;)Z
    .locals 4

    .line 420
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrOpen:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 421
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    .line 422
    :cond_0
    return v1

    .line 424
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-lez v0, :cond_5

    .line 425
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerTarget:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatable(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 426
    :cond_2
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerHeld:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerWasLong:Z

    if-nez v0, :cond_4

    .line 427
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getFlags()I

    move-result v0

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_3

    .line 428
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-le p1, v1, :cond_4

    .line 429
    :cond_3
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerTarget:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->longSymbol(Landroid/view/View;)V

    .line 431
    :cond_4
    return v1

    .line 433
    :cond_5
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->cancelCenter()V

    .line 434
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selected()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerTarget:Landroid/view/View;

    .line 435
    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerHeld:Z

    .line 436
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerTarget:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatable(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 437
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerTarget:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->beginRepeat(Landroid/view/View;)V

    .line 438
    return v1

    .line 440
    :cond_6
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerTarget:Landroid/view/View;

    .line 441
    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda22;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Landroid/view/View;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->longPressTask:Ljava/lang/Runnable;

    .line 442
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->longPressTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1fe

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 443
    return v1
.end method

.method private remoteCenterUp()Z
    .locals 5

    .line 446
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrOpen:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 447
    :cond_0
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerHeld:Z

    if-nez v0, :cond_1

    return v1

    .line 448
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerTarget:Landroid/view/View;

    .line 449
    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatable(Landroid/view/View;)Z

    move-result v2

    .line 450
    iget-boolean v3, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerWasLong:Z

    .line 451
    iget-object v4, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->alternates:Ljava/util/IdentityHashMap;

    invoke-virtual {v4, v0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 452
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->cancelCenter()V

    .line 453
    if-eqz v2, :cond_2

    return v1

    .line 454
    :cond_2
    if-eqz v0, :cond_4

    .line 455
    const-string v2, "JMGO_SETTINGS_IME"

    if-eqz v3, :cond_3

    if-eqz v4, :cond_3

    .line 456
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "REMOTE_LONG_SYMBOL_COMMIT "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    invoke-direct {p0, v4}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->insertExact(Ljava/lang/String;)V

    goto :goto_0

    .line 459
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "REMOTE_SELECT row="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " col="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    .line 463
    :cond_4
    :goto_0
    return v1
.end method

.method private render()V
    .locals 17

    .line 655
    move-object/from16 v8, p0

    iget-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 656
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->alternates:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    .line 657
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatableActions:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    .line 658
    const/4 v9, 0x0

    iput-object v9, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->spaceLabel:Landroid/widget/TextView;

    .line 659
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dismissSymbolPreview()V

    .line 660
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->cancelCenter()V

    .line 661
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->frame:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->frame:Landroid/widget/LinearLayout;

    goto :goto_0

    .line 662
    :cond_0
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->frame:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 663
    :goto_0
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->frame:Landroid/widget/LinearLayout;

    .line 664
    const/4 v10, 0x1

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 665
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 666
    const v1, -0xe4e0df

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 667
    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {v8, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v8, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v4

    invoke-direct {v8, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {v8, v6}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 670
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 671
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 672
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v8, v4}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v5

    invoke-direct {v8, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v3

    invoke-direct {v8, v4}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v4

    invoke-direct {v8, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v1

    invoke-virtual {v2, v5, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 673
    const v1, -0xdad5d3

    const v3, -0xb8ada9

    invoke-direct {v8, v1, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 674
    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {v8, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v3

    sub-int/2addr v1, v3

    .line 675
    const/high16 v3, 0x44390000    # 740.0f

    invoke-direct {v8, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v3

    const/high16 v4, 0x438c0000    # 280.0f

    invoke-direct {v8, v4}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v4

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 676
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 677
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 678
    const/4 v11, 0x0

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 679
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x421c0000    # 39.0f

    invoke-direct {v8, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 684
    const/high16 v3, 0x42040000    # 33.0f

    invoke-direct {v8, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 685
    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 686
    const-string v1, "LEFT"

    const-string v3, "RIGHT"

    const-string v5, "QR"

    const-string v6, "MIC"

    const-string v12, "\u232b"

    filled-new-array {v5, v6, v1, v3, v12}, [Ljava/lang/String;

    move-result-object v1

    .line 687
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s639:Ljava/lang/String;

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s648:Ljava/lang/String;

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s638:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s649:Ljava/lang/String;

    filled-new-array {v6, v3, v7, v7, v5}, [Ljava/lang/String;

    move-result-object v3

    .line 688
    const/4 v13, 0x5

    new-array v5, v13, [Ljava/lang/Runnable;

    new-instance v6, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda8;

    invoke-direct {v6, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda8;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    aput-object v6, v5, v11

    new-instance v6, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda14;

    invoke-direct {v6, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda14;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    aput-object v6, v5, v10

    new-instance v6, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda15;

    invoke-direct {v6, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda15;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    const/4 v14, 0x2

    aput-object v6, v5, v14

    new-instance v6, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda16;

    invoke-direct {v6, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda16;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    const/4 v15, 0x3

    aput-object v6, v5, v15

    new-instance v6, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda17;

    invoke-direct {v6, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda17;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    const/16 v16, 0x4

    aput-object v6, v5, v16

    .line 695
    move v6, v11

    :goto_1
    if-ge v6, v13, :cond_3

    .line 696
    nop

    .line 697
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 698
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x11

    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 699
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v15, v11, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 700
    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v8, v10}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v9

    iput v9, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-direct {v8, v10}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v9

    iput v9, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 701
    invoke-virtual {v0, v7, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 702
    aget-object v9, v1, v6

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    .line 703
    new-instance v9, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;

    aget-object v10, v1, v6

    invoke-direct {v9, v8, v10}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ToolIconTile;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    aget-object v9, v1, v6

    const/16 v10, 0x12

    invoke-direct {v8, v9, v10, v11}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->tile(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v9

    .line 704
    :goto_2
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-direct {v8, v15}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v15

    invoke-direct {v10, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 705
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 706
    aget-object v15, v3, v6

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 707
    const/high16 v13, 0x41100000    # 9.0f

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextSize(F)V

    const v13, -0x47383c

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 708
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x41500000    # 13.0f

    invoke-direct {v8, v15}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v15

    invoke-direct {v13, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 709
    new-instance v7, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda18;

    invoke-direct {v7, v5, v6}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda18;-><init>([Ljava/lang/Runnable;I)V

    invoke-virtual {v9, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 710
    invoke-direct {v8, v9, v11, v6}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->focusGrid(Landroid/view/View;II)V

    .line 711
    if-lt v6, v14, :cond_2

    aget-object v7, v5, v6

    invoke-direct {v8, v9, v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->bindRepeat(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 695
    :cond_2
    add-int/lit8 v6, v6, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v13, 0x5

    const/4 v15, 0x3

    goto/16 :goto_1

    .line 715
    :cond_3
    const/4 v9, 0x0

    iput-object v9, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->message:Landroid/widget/TextView;

    .line 716
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->keys:Landroid/widget/LinearLayout;

    .line 717
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->keys:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 719
    iget-object v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->keys:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x432b0000    # 171.0f

    invoke-direct {v8, v3}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v3

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 720
    const-string v0, "1 2 3 4 5 6 7 8 9 0"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 721
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x1c

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->row([Ljava/lang/String;IIZ[I[Ljava/lang/Runnable;)V

    .line 722
    iget-boolean v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    if-eqz v0, :cond_4

    sget-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->SYMBOLS:[Ljava/lang/String;

    :goto_3
    move-object v10, v0

    goto :goto_4

    :cond_4
    iget-boolean v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v0, :cond_5

    sget-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->RU:[Ljava/lang/String;

    goto :goto_3

    :cond_5
    sget-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->EN:[Ljava/lang/String;

    goto :goto_3

    .line 723
    :goto_4
    move v13, v11

    :goto_5
    if-ge v13, v14, :cond_8

    .line 724
    aget-object v0, v10, v13

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v2, v13, 0x2

    .line 725
    iget-boolean v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    if-eqz v0, :cond_6

    move-object v7, v9

    goto :goto_7

    :cond_6
    iget-boolean v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v0, :cond_7

    sget-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->RU_HINTS:[[Ljava/lang/String;

    aget-object v0, v0, v13

    goto :goto_6

    :cond_7
    sget-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->EN_HINTS:[[Ljava/lang/String;

    aget-object v0, v0, v13

    :goto_6
    move-object v7, v0

    .line 724
    :goto_7
    const/16 v3, 0x1e

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->row([Ljava/lang/String;IIZ[I[Ljava/lang/Runnable;[Ljava/lang/String;)V

    .line 723
    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    .line 726
    :cond_8
    aget-object v0, v10, v14

    invoke-static {v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 731
    iget-boolean v1, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    const/4 v2, 0x1

    .line 732
    xor-int/2addr v1, v2

    array-length v3, v0

    add-int/2addr v3, v1

    add-int/2addr v3, v2

    new-array v2, v3, [Ljava/lang/String;

    .line 733
    new-array v6, v3, [Ljava/lang/Runnable;

    .line 734
    iget-boolean v4, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    if-nez v4, :cond_9

    .line 735
    const-string v4, "\u21e7"

    aput-object v4, v2, v11

    .line 736
    new-instance v4, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda19;

    invoke-direct {v4, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda19;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    aput-object v4, v6, v11

    .line 738
    :cond_9
    move v4, v11

    :goto_8
    array-length v5, v0

    if-ge v4, v5, :cond_a

    .line 739
    aget-object v5, v0, v4

    .line 740
    add-int v7, v4, v1

    aput-object v5, v2, v7

    .line 741
    new-instance v10, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda20;

    invoke-direct {v10, v8, v5}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda20;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)V

    aput-object v10, v6, v7

    .line 738
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 743
    :cond_a
    add-int/lit8 v4, v3, -0x1

    aput-object v12, v2, v4

    .line 744
    new-instance v5, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda17;

    invoke-direct {v5, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda17;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    aput-object v5, v6, v4

    .line 745
    nop

    .line 746
    iget-boolean v4, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    if-nez v4, :cond_d

    .line 747
    iget-boolean v4, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v4, :cond_b

    sget-object v4, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->RU_HINTS:[[Ljava/lang/String;

    aget-object v4, v4, v14

    goto :goto_9

    :cond_b
    sget-object v4, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->EN_HINTS:[[Ljava/lang/String;

    aget-object v4, v4, v14

    .line 748
    :goto_9
    new-array v3, v3, [Ljava/lang/String;

    .line 749
    move v5, v11

    :goto_a
    array-length v7, v4

    if-ge v5, v7, :cond_c

    array-length v7, v0

    if-ge v5, v7, :cond_c

    .line 750
    add-int v7, v5, v1

    aget-object v9, v4, v5

    aput-object v9, v3, v7

    .line 749
    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    .line 752
    :cond_c
    move-object v7, v3

    goto :goto_b

    .line 746
    :cond_d
    move-object v7, v9

    .line 752
    :goto_b
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x4

    const/16 v9, 0x1e

    move-object/from16 v0, p0

    move-object v1, v2

    move v2, v3

    move v3, v9

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->row([Ljava/lang/String;IIZ[I[Ljava/lang/Runnable;[Ljava/lang/String;)V

    .line 753
    iget-boolean v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    if-eqz v0, :cond_e

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s650:Ljava/lang/String;

    goto :goto_c

    :cond_e
    const-string v0, "?123"

    :goto_c
    move-object v1, v0

    iget-boolean v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v0, :cond_f

    const-string v0, "RU / EN"

    goto :goto_d

    :cond_f
    const-string v0, "EN / RU"

    :goto_d
    move-object v2, v0

    .line 754
    iget-boolean v0, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v0, :cond_10

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s651:Ljava/lang/String;

    goto :goto_e

    :cond_10
    const-string v0, "English"

    :goto_e
    move-object v3, v0

    const-string v5, "."

    const-string v6, "\u21b5"

    const-string v4, ","

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    .line 755
    const/4 v0, 0x6

    new-array v5, v0, [I

    fill-array-data v5, :array_0

    .line 756
    new-array v6, v0, [Ljava/lang/Runnable;

    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda21;

    invoke-direct {v0, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda21;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    aput-object v0, v6, v11

    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda9;

    invoke-direct {v0, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda9;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    const/4 v2, 0x1

    aput-object v0, v6, v2

    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda10;

    invoke-direct {v0, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda10;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    aput-object v0, v6, v14

    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda11;

    invoke-direct {v0, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda11;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    const/4 v2, 0x3

    aput-object v0, v6, v2

    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda12;

    invoke-direct {v0, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda12;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    aput-object v0, v6, v16

    new-instance v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda13;

    invoke-direct {v0, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda13;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    const/4 v2, 0x5

    aput-object v0, v6, v2

    .line 764
    const/16 v3, 0x22

    const/4 v4, 0x1

    const/4 v2, 0x5

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->row([Ljava/lang/String;IIZ[I[Ljava/lang/Runnable;)V

    .line 765
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->updateSpaceStatus()V

    .line 766
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->highlightSelection()V

    .line 767
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "KEYBOARD_RENDER locale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v1, :cond_11

    const-string v1, "RU"

    goto :goto_f

    :cond_11
    const-string v1, "EN"

    :goto_f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " symbol="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " password="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, v8, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->password:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_SETTINGS_IME"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    return-void

    :array_0
    .array-data 4
        0xc
        0xe
        0x2f
        0x8
        0x8
        0xd
    .end array-data
.end method

.method private repeatable(Landroid/view/View;)Z
    .locals 1

    .line 338
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatableActions:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static resumeVoiceAfterGrant()V
    .locals 3

    .line 978
    sget-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->foreground:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    .line 979
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->main:Landroid/os/Handler;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda7;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 980
    :cond_0
    return-void
.end method

.method private row([Ljava/lang/String;IIZ[I[Ljava/lang/Runnable;)V
    .locals 8

    .line 529
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->row([Ljava/lang/String;IIZ[I[Ljava/lang/Runnable;[Ljava/lang/String;)V

    .line 530
    return-void
.end method

.method private row([Ljava/lang/String;IIZ[I[Ljava/lang/Runnable;[Ljava/lang/String;)V
    .locals 16

    .line 533
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 534
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 535
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v8, p3

    int-to-float v8, v8

    invoke-direct {v0, v8}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v8

    const/4 v9, -0x1

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 536
    const/4 v8, 0x1

    if-ne v2, v8, :cond_0

    const/high16 v10, 0x40e00000    # 7.0f

    goto :goto_0

    :cond_0
    const/high16 v10, 0x40400000    # 3.0f

    :goto_0
    invoke-direct {v0, v10}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 537
    iget-object v10, v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 538
    iget-boolean v7, v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-nez v7, :cond_2

    iget-boolean v7, v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    if-nez v7, :cond_2

    const/4 v7, 0x3

    if-eq v2, v7, :cond_1

    const/4 v7, 0x4

    if-ne v2, v7, :cond_2

    :cond_1
    array-length v7, v1

    const/16 v10, 0x9

    if-ne v7, v10, :cond_2

    if-nez p5, :cond_2

    goto :goto_1

    :cond_2
    move v8, v6

    .line 540
    :goto_1
    const/high16 v7, 0x3f000000    # 0.5f

    if-eqz v8, :cond_3

    .line 541
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 542
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v6, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 544
    :cond_3
    move v10, v6

    :goto_2
    array-length v11, v1

    if-ge v10, v11, :cond_c

    .line 545
    nop

    .line 546
    aget-object v11, v1, v10

    .line 547
    if-eqz v4, :cond_4

    array-length v12, v4

    if-ge v10, v12, :cond_4

    aget-object v12, v4, v10

    goto :goto_3

    :cond_4
    const/4 v12, 0x0

    .line 549
    :goto_3
    const-string v13, "\u21e7"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 550
    new-instance v12, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;

    invoke-direct {v12, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$ShiftTile;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    goto :goto_5

    .line 551
    :cond_5
    if-eqz v12, :cond_6

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_6

    .line 552
    new-instance v13, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;

    invoke-direct {v13, v0, v11, v12}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    nop

    .line 554
    iget-object v14, v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->alternates:Ljava/util/IdentityHashMap;

    invoke-virtual {v14, v13, v12}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    nop

    .line 556
    new-instance v14, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda3;

    invoke-direct {v14, v0, v12}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)V

    invoke-virtual {v13, v14}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$LetterTile;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 563
    move-object v12, v13

    goto :goto_5

    .line 564
    :cond_6
    if-eqz p4, :cond_7

    const/16 v12, 0x10

    goto :goto_4

    :cond_7
    const/16 v12, 0x14

    :goto_4
    invoke-direct {v0, v11, v12, v6}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->tile(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v12

    .line 566
    :goto_5
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    .line 567
    if-eqz p5, :cond_8

    aget v14, p5, v10

    int-to-float v14, v14

    goto :goto_6

    :cond_8
    const/high16 v14, 0x3f800000    # 1.0f

    :goto_6
    invoke-direct {v13, v6, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 568
    const/high16 v14, 0x40000000    # 2.0f

    invoke-direct {v0, v14}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v15

    iput v15, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-direct {v0, v14}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dp(F)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 569
    invoke-virtual {v5, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 570
    if-eqz v3, :cond_9

    new-instance v13, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda4;

    invoke-direct {v13, v3, v10}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda4;-><init>([Ljava/lang/Runnable;I)V

    invoke-virtual {v12, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_7

    .line 571
    :cond_9
    new-instance v13, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda5;

    invoke-direct {v13, v0, v11}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda5;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 572
    :goto_7
    invoke-direct {v0, v12, v2, v10}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->focusGrid(Landroid/view/View;II)V

    .line 573
    const-string v13, "\u232b"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    if-eqz v3, :cond_a

    aget-object v11, v3, v10

    if-eqz v11, :cond_a

    .line 574
    aget-object v11, v3, v10

    invoke-direct {v0, v12, v11}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->bindRepeat(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 575
    :cond_a
    const/4 v11, 0x5

    if-ne v2, v11, :cond_b

    const/4 v11, 0x2

    if-ne v10, v11, :cond_b

    instance-of v11, v12, Landroid/widget/TextView;

    if-eqz v11, :cond_b

    .line 576
    check-cast v12, Landroid/widget/TextView;

    iput-object v12, v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->spaceLabel:Landroid/widget/TextView;

    .line 544
    :cond_b
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_2

    .line 578
    :cond_c
    if-eqz v8, :cond_d

    .line 579
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 580
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 582
    :cond_d
    return-void
.end method

.method private selected()Landroid/view/View;
    .locals 4

    .line 327
    iget v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    const/4 v1, 0x0

    if-ltz v0, :cond_3

    iget v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    goto :goto_1

    .line 328
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->navigation:Ljava/util/ArrayList;

    iget v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 329
    iget v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    if-ltz v2, :cond_2

    iget v2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v2, v3, :cond_1

    goto :goto_0

    .line 330
    :cond_1
    iget v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0

    .line 329
    :cond_2
    :goto_0
    return-object v1

    .line 327
    :cond_3
    :goto_1
    return-object v1
.end method

.method private static split(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 583
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private startVoice()V
    .locals 7

    .line 982
    const-string v0, "JMGO_SETTINGS_IME"

    const-string v1, "checking_availability"

    const-string v2, "ime_voice"

    const-string v3, "recognizer"

    invoke-static {p0, v2, v3, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 983
    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->password:Z

    if-nez v1, :cond_2

    invoke-static {p0}, Landroid/speech/SpeechRecognizer;->isRecognitionAvailable(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 986
    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopVoice()V

    .line 987
    iget v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->editorGeneration:I

    .line 988
    iget-boolean v4, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v4, :cond_1

    const-string v4, "ru-RU"

    goto :goto_0

    :cond_1
    const-string v4, "en-US"

    .line 990
    :goto_0
    :try_start_0
    invoke-static {p0}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v5

    iput-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->speech:Landroid/speech/SpeechRecognizer;

    .line 991
    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->speech:Landroid/speech/SpeechRecognizer;

    new-instance v6, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;

    invoke-direct {v6, p0, v4, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$3;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;Ljava/lang/String;I)V

    invoke-virtual {v5, v6}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    .line 1024
    new-instance v1, Landroid/content/Intent;

    const-string v5, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v1, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1025
    const-string v5, "android.speech.extra.LANGUAGE_MODEL"

    const-string v6, "free_form"

    invoke-virtual {v1, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1027
    const-string v5, "android.speech.extra.LANGUAGE"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1028
    const-string v5, "android.speech.extra.LANGUAGE_PREFERENCE"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1029
    const-string v5, "android.speech.extra.MAX_RESULTS"

    const/4 v6, 0x1

    invoke-virtual {v1, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1030
    iput-boolean v6, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->voiceActive:Z

    .line 1031
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->updateSpaceStatus()V

    .line 1032
    iget-object v5, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->speech:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v5, v1}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V

    .line 1033
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "VOICE_START locale="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1034
    const-string v1, "start_listening"

    invoke-static {p0, v2, v3, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1040
    goto :goto_1

    .line 1035
    :catchall_0
    move-exception v1

    .line 1036
    const-string v3, "VOICE_FAILED"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1037
    const-string v0, "recognizer_start"

    invoke-static {p0, v2, v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1038
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s652:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V

    .line 1039
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopVoice()V

    .line 1041
    :goto_1
    return-void

    .line 984
    :cond_2
    :goto_2
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s653:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V

    return-void
.end method

.method private stopRepeat()V
    .locals 3

    .line 333
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatJob:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatJob:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 334
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatJob:Ljava/lang/Runnable;

    .line 335
    iget-object v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatTarget:Landroid/view/View;

    if-eqz v1, :cond_1

    const-string v1, "JMGO_SETTINGS_IME"

    const-string v2, "HOLD_STOP"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    :cond_1
    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->repeatTarget:Landroid/view/View;

    .line 337
    return-void
.end method

.method private stopVoice()V
    .locals 1

    .line 956
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->voiceActive:Z

    .line 957
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->updateSpaceStatus()V

    .line 958
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->speech:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    .line 959
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->speech:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->speech:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 960
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->speech:Landroid/speech/SpeechRecognizer;

    .line 962
    :cond_0
    return-void
.end method

.method private switchLanguage()V
    .locals 2

    .line 816
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->voiceActive:Z

    .line 817
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopVoice()V

    .line 818
    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    .line 819
    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->startVoice()V

    .line 820
    :cond_0
    return-void
.end method

.method private tile(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 2

    .line 129
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 130
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    if-eqz p3, :cond_0

    const p1, -0xe4e0df

    goto :goto_0

    :cond_0
    const p1, -0xa080b

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    const-string p1, "sans-serif"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 133
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 134
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 135
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 136
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 137
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 138
    if-eqz p3, :cond_1

    const p1, -0x563506

    goto :goto_1

    :cond_1
    const p1, -0xc5bfbc

    :goto_1
    invoke-direct {p0, p1, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 139
    new-instance p1, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0, p3, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda6;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;ZLandroid/widget/TextView;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 144
    return-object v0
.end method

.method private updateSpaceStatus()V
    .locals 2

    .line 822
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->spaceLabel:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 823
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->spaceLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->voiceActive:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s654:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v1, "Speak\u2026"

    goto :goto_0

    :cond_2
    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v1, :cond_3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s651:Ljava/lang/String;

    goto :goto_0

    :cond_3
    const-string v1, "English"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 824
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->spaceLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->voiceActive:Z

    if-eqz v1, :cond_4

    const v1, -0xab237e

    goto :goto_1

    :cond_4
    const v1, -0xa080b

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 825
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VOICE_SPACE locale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->ru:Z

    if-eqz v1, :cond_5

    const-string v1, "RU"

    goto :goto_2

    :cond_5
    const-string v1, "EN"

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " active="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->voiceActive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_SETTINGS_IME"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    return-void
.end method

.method private voice()V
    .locals 3

    .line 964
    const-string v0, "button"

    const-string v1, "clicked"

    const-string v2, "ime_voice"

    invoke-static {p0, v2, v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 965
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->password:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s655:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V

    return-void

    .line 966
    :cond_0
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 968
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jmgo/setting/recovery/SettingsPlusVoicePermissionActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 969
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 970
    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->startActivity(Landroid/content/Intent;)V

    .line 971
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s656:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->notice(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 972
    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "JMGO_SETTINGS_IME"

    const-string v2, "VOICE_PERMISSION_UI_UNAVAILABLE"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 973
    :goto_0
    return-void

    .line 975
    :cond_1
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->startVoice()V

    .line 976
    return-void
.end method


# virtual methods
.method synthetic lambda$bindRepeat$1$com-jmgo-setting-recovery-SettingsPlusKeyboardIme(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 364
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    .line 377
    return v1

    .line 369
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_0

    .line 370
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-lez p1, :cond_1

    .line 371
    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopRepeat()V

    .line 372
    :cond_1
    return v1

    .line 375
    :pswitch_1
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopRepeat()V

    .line 376
    return v1

    .line 366
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->beginRepeat(Landroid/view/View;)V

    .line 367
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method synthetic lambda$focusGrid$3$com-jmgo-setting-recovery-SettingsPlusKeyboardIme(IILandroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 520
    invoke-static {p4}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isArrow(I)Z

    move-result p3

    if-nez p3, :cond_0

    invoke-static {p4}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isSelect(I)Z

    move-result p3

    if-nez p3, :cond_0

    const/4 p1, 0x0

    return p1

    .line 521
    :cond_0
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-nez p3, :cond_1

    invoke-virtual {p5}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p3

    if-nez p3, :cond_1

    .line 522
    iput p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionRow:I

    iput p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->selectionCol:I

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->highlightSelection()V

    .line 524
    :cond_1
    invoke-direct {p0, p4, p5}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dispatchRemote(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$remoteCenterDown$2$com-jmgo-setting-recovery-SettingsPlusKeyboardIme(Landroid/view/View;)V
    .locals 0

    .line 441
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->longSymbol(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$render$11$com-jmgo-setting-recovery-SettingsPlusKeyboardIme()V
    .locals 1

    .line 736
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->shift:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->shift:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    return-void
.end method

.method synthetic lambda$render$12$com-jmgo-setting-recovery-SettingsPlusKeyboardIme(Ljava/lang/String;)V
    .locals 0

    .line 741
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->insert(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$render$13$com-jmgo-setting-recovery-SettingsPlusKeyboardIme()V
    .locals 1

    .line 757
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->symbols:Z

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    return-void
.end method

.method synthetic lambda$render$14$com-jmgo-setting-recovery-SettingsPlusKeyboardIme()V
    .locals 1

    .line 759
    const-string v0, " "

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->insert(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$render$15$com-jmgo-setting-recovery-SettingsPlusKeyboardIme()V
    .locals 1

    .line 760
    const-string v0, ","

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->insert(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$render$16$com-jmgo-setting-recovery-SettingsPlusKeyboardIme()V
    .locals 1

    .line 761
    const-string v0, "."

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->insert(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$render$7$com-jmgo-setting-recovery-SettingsPlusKeyboardIme()V
    .locals 1

    .line 689
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->openQr(Z)V

    return-void
.end method

.method synthetic lambda$render$8$com-jmgo-setting-recovery-SettingsPlusKeyboardIme()V
    .locals 1

    .line 691
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->moveCaret(I)V

    return-void
.end method

.method synthetic lambda$render$9$com-jmgo-setting-recovery-SettingsPlusKeyboardIme()V
    .locals 1

    .line 692
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->moveCaret(I)V

    return-void
.end method

.method synthetic lambda$row$4$com-jmgo-setting-recovery-SettingsPlusKeyboardIme(Ljava/lang/String;Landroid/view/View;)Z
    .locals 4

    .line 557
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->centerHeld:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 558
    :cond_0
    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->previewSymbol(Landroid/view/View;Ljava/lang/String;)V

    .line 559
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->insertExact(Ljava/lang/String;)V

    .line 560
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->main:Landroid/os/Handler;

    new-instance p2, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;)V

    const-wide/16 v2, 0x1c2

    invoke-virtual {p1, p2, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 561
    return v1
.end method

.method synthetic lambda$row$6$com-jmgo-setting-recovery-SettingsPlusKeyboardIme(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 571
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->insert(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$tile$0$com-jmgo-setting-recovery-SettingsPlusKeyboardIme(ZLandroid/widget/TextView;Landroid/view/View;Z)V
    .locals 2

    .line 140
    if-eqz p4, :cond_0

    const v0, -0xa49995

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    const v0, -0x563506

    goto :goto_0

    :cond_1
    const v0, -0xc5bfbc

    .line 141
    :goto_0
    if-eqz p4, :cond_2

    const v1, -0x3a2714

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 140
    :goto_1
    invoke-direct {p0, v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->background(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 142
    if-eqz p4, :cond_3

    const/4 p1, -0x1

    goto :goto_2

    :cond_3
    if-eqz p1, :cond_4

    const p1, -0xe4e0df

    goto :goto_2

    :cond_4
    const p1, -0xa080b

    :goto_2
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 143
    return-void
.end method

.method public onCreateInputView()Landroid/view/View;
    .locals 1

    .line 642
    sput-object p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->foreground:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    .line 643
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->frame:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    .line 650
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopVoice()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->cancelCenter()V

    .line 651
    sget-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->foreground:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->foreground:Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;

    .line 652
    :cond_0
    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onDestroy()V

    .line 653
    return-void
.end method

.method public onFinishInput()V
    .locals 1

    .line 633
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopVoice()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->cancelCenter()V

    .line 634
    iget v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->editorGeneration:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->editorGeneration:I

    .line 635
    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onFinishInput()V

    .line 636
    return-void
.end method

.method public onFinishInputView(Z)V
    .locals 0

    .line 638
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->stopVoice()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->cancelCenter()V

    .line 639
    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService;->onFinishInputView(Z)V

    .line 640
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 940
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IME_ON_KEY_DOWN code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " inputShown="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isInputViewShown()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_SETTINGS_IME"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 941
    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrOpen:Z

    if-eqz v0, :cond_0

    .line 942
    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrBackConsumed:Z

    .line 943
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    return v1

    .line 945
    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isInputViewShown()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dispatchRemote(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 946
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/inputmethodservice/InputMethodService;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 949
    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrBackConsumed:Z

    if-eqz v0, :cond_0

    .line 950
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->qrBackConsumed:Z

    return v1

    .line 952
    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->isInputViewShown()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->dispatchRemote(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 953
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/inputmethodservice/InputMethodService;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onStartInput(Landroid/view/inputmethod/EditorInfo;Z)V
    .locals 0

    .line 627
    invoke-super {p0, p1, p2}, Landroid/inputmethodservice/InputMethodService;->onStartInput(Landroid/view/inputmethod/EditorInfo;Z)V

    .line 628
    iget p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->editorGeneration:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->editorGeneration:I

    .line 629
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->privateField(Landroid/view/inputmethod/EditorInfo;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->password:Z

    .line 630
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->closeQr()V

    .line 631
    return-void
.end method

.method public onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V
    .locals 0

    .line 646
    invoke-super {p0, p1, p2}, Landroid/inputmethodservice/InputMethodService;->onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V

    .line 647
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->render()V

    .line 648
    return-void
.end method
