.class public final Lcom/jmgo/setting/recovery/RemoteKeyBridge;
.super Ljava/lang/Object;
.source "RemoteKeyBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;
    }
.end annotation


# static fields
.field private static final CLONE:Ljava/lang/String; = "com.jmgo.setting.clone"

.field private static final CODES:[I

.field private static final H:Landroid/os/Handler;

.field private static final IDS:[Ljava/lang/String;

.field private static final LONG_MS:J = 0x339L

.field private static final NAMES:[Ljava/lang/String;

.field private static final PAGE_ITEMS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "[",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static final PREF:Ljava/lang/String; = "setting_config"

.field private static final QUICK_PREFIX:[Ljava/lang/String;

.field private static final QUICK_VALUE:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "JMGO-RemoteKeys"

.field private static activeCode:I

.field private static activeGesture:I

.field private static activeMenuCode:I

.field private static lastActionAt:J

.field private static lastActionCode:I

.field private static lastActualKeyAt:J

.field private static lastActualKeyCode:I

.field private static lastRecoverAt:J

.field private static longDone:Z

.field private static longTask:Ljava/lang/Runnable;

.field private static pressedAt:J

.field private static pressedCode:I

.field private static repeatHeld:Z

.field private static repeatTask:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 26

    .line 20
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->CODES:[I

    .line 21
    const-string v5, "app_button_green"

    const-string v6, "app_button_yellow"

    const-string v1, "app_button_ptz"

    const-string v2, "app_button_karaoke"

    const-string v3, "app_button_cast"

    const-string v4, "app_button_blue"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->IDS:[Ljava/lang/String;

    .line 22
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s613:Ljava/lang/String;

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s614:Ljava/lang/String;

    const-string v1, "PTZ"

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s615:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s616:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s617:Ljava/lang/String;

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->NAMES:[Ljava/lang/String;

    .line 23
    const-string v24, "__quick.sound_fine_advanced__"

    const-string v25, "__quick.phone_transfer__"

    const-string v1, "__quick.settings_compact__"

    const-string v2, "__quick.settings_full__"

    const-string v3, "__quick.brightness_up__"

    const-string v4, "__quick.brightness_down__"

    const-string v5, "__quick.aperture_up__"

    const-string v6, "__quick.aperture_down__"

    const-string v7, "__quick.smart_brightness_up__"

    const-string v8, "__quick.smart_brightness_down__"

    const-string v9, "__quick.next_active_input__"

    const-string v10, "__quick.airmouse__"

    const-string v11, "__quick.open_recents__"

    const-string v12, "__quick.memc_cycle__"

    const-string v13, "__quick.sound_voice_cycle__"

    const-string v14, "__quick.sound_dialogue_cycle__"

    const-string v15, "__quick.sound_night_toggle__"

    const-string v16, "__quick.sound_fine_toggle__"

    const-string v17, "__quick.sound_bass_toggle__"

    const-string v18, "__quick.sound_presets_cycle__"

    const-string v19, "__quick.sound_voice_advanced__"

    const-string v20, "__quick.sound_dialogue_advanced__"

    const-string v21, "__quick.sound_night_advanced__"

    const-string v22, "__quick.sound_eq_advanced__"

    const-string v23, "__quick.sound_presets_advanced__"

    filled-new-array/range {v1 .. v25}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_PREFIX:[Ljava/lang/String;

    .line 31
    const-string v24, "SOUND_FINE_ADVANCED"

    const-string v25, "OPEN_PHONE_TRANSFER"

    const-string v1, "OPEN_COMPACT"

    const-string v2, "OPEN_FULL"

    const-string v3, "BRIGHTNESS_UP"

    const-string v4, "BRIGHTNESS_DOWN"

    const-string v5, "APERTURE_UP"

    const-string v6, "APERTURE_DOWN"

    const-string v7, "SMART_BRIGHTNESS_UP"

    const-string v8, "SMART_BRIGHTNESS_DOWN"

    const-string v9, "NEXT_ACTIVE_INPUT"

    const-string v10, "AIRMOUSE_TOGGLE"

    const-string v11, "OPEN_RECENTS"

    const-string v12, "MEMC_CYCLE"

    const-string v13, "SOUND_SEPARATION_CYCLE"

    const-string v14, "SOUND_DIALOGUE_CYCLE"

    const-string v15, "SOUND_NIGHT_TOGGLE"

    const-string v16, "SOUND_FINE_TOGGLE"

    const-string v17, "SOUND_BASS_TOGGLE"

    const-string v18, "SOUND_PRESET_CYCLE"

    const-string v19, "SOUND_SEPARATION_ADVANCED"

    const-string v20, "SOUND_DIALOGUE_ADVANCED"

    const-string v21, "SOUND_NIGHT_ADVANCED"

    const-string v22, "SOUND_EQ_ADVANCED"

    const-string v23, "SOUND_PRESETS_ADVANCED"

    filled-new-array/range {v1 .. v25}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_VALUE:[Ljava/lang/String;

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    .line 40
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->PAGE_ITEMS:Ljava/util/WeakHashMap;

    .line 41
    const/4 v0, 0x0

    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedCode:I

    .line 43
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActualKeyAt:J

    sput-wide v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionAt:J

    sput-wide v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastRecoverAt:J

    .line 44
    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActualKeyCode:I

    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionCode:I

    .line 45
    sput-wide v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedAt:J

    .line 46
    sput-boolean v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatHeld:Z

    .line 49
    sput-boolean v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z

    return-void

    :array_0
    .array-data 4
        0x2c4
        0x2c6
        0x2c7
        0x2c8
        0x2c9
        0x2ca
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .locals 1

    .line 18
    sget v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedCode:I

    return v0
.end method

.method static synthetic access$100()Z
    .locals 1

    .line 18
    sget-boolean v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatHeld:Z

    return v0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .locals 1

    .line 18
    sget-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    return-object v0
.end method

.method private static approvedOem(Ljava/lang/String;)Z
    .locals 3

    .line 248
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 249
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->approved()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    .line 250
    iget-object v2, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    .line 251
    :cond_2
    return v0

    .line 248
    :cond_3
    :goto_0
    return v0
.end method

.method public static attach(Ljava/lang/Object;Landroid/view/View;)V
    .locals 9

    .line 85
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 86
    const-string v1, "Attaching programmable buttons to root"

    const-string v2, "JMGO-RemoteKeys"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    const/4 v1, 0x0

    :goto_0
    sget-object v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->IDS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_3

    .line 88
    sget-object v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->CODES:[I

    aget v3, v3, v1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget-object v5, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->IDS:[Ljava/lang/String;

    aget-object v5, v5, v1

    const-string v6, "id"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 89
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 90
    if-nez v4, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing remote key row "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->IDS:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 91
    :cond_0
    :try_start_0
    new-instance v5, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->click(Landroid/view/View;Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    goto :goto_1

    :catch_0
    move-exception v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to attach button "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 93
    :goto_1
    const/16 v5, 0x2c4

    if-ne v3, v5, :cond_2

    .line 95
    :try_start_1
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v5, "ptz_button"

    const-string v6, "drawable"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 96
    if-lez v3, :cond_1

    const-string v5, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "showPopPicture"

    const-class v7, Landroid/view/View;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7, v8}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v4, v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v5, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 97
    :cond_1
    goto :goto_2

    :catch_1
    move-exception v3

    const-string v4, "PTZ popup image not available"

    invoke-static {v2, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 100
    :cond_3
    return-void
.end method

.method private static beginAutoRepeat(Landroid/content/Context;ILjava/lang/String;)V
    .locals 4

    .line 400
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatHeld:Z

    sput-boolean v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z

    .line 405
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionAt:J

    .line 406
    sput p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionCode:I

    .line 407
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OWNER_REPEATING_KEY key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO-RemoteKeys"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->quick(Landroid/content/Context;Ljava/lang/String;)V

    .line 409
    sget-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 410
    :cond_0
    new-instance v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;

    invoke-direct {v0, p1, p0, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge$1;-><init>(ILandroid/content/Context;Ljava/lang/String;)V

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    .line 419
    sget-object p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    sget-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    const-wide/16 v0, 0x339

    invoke-static {p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatInterval(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 420
    return-void
.end method

.method public static boundPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 330
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    sget v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sget v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "APP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sget v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    .line 331
    invoke-static {p0, v0, v1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 330
    :goto_0
    return p0
.end method

.method public static boundPseudo(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    .line 321
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 322
    :cond_0
    sget v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sget v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    invoke-static {p0, v0, v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v0

    sget v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sget v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    .line 323
    const-string v2, "NONE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string p0, "__quick.none__"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 324
    :cond_1
    const-string v2, "LEGACY"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string p0, "__quick.settings_stock__"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 325
    :cond_2
    const-string v2, "OEM_ACTION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "__oem."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "__"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 326
    :cond_3
    move v2, v1

    :goto_0
    sget-object v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_VALUE:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_5

    const-string v3, "QUICK_ACTION"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_VALUE:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_PREFIX:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 327
    :cond_5
    return v1

    .line 321
    :cond_6
    :goto_1
    return v1
.end method

.method public static cancelCompactPicker()V
    .locals 1

    .line 52
    const/4 v0, 0x0

    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    return-void
.end method

.method public static captureSelection(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 12

    .line 271
    const-string v0, "__oem."

    const-string v1, " gesture="

    const-string v2, "JMGO-RemoteKeys"

    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_11

    if-nez p1, :cond_0

    goto/16 :goto_7

    .line 273
    :cond_0
    const/4 v3, 0x1

    :try_start_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Selection capture begins button="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget v6, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget v6, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " target="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    const-string v5, "getContext"

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    .line 275
    sget v5, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sget v6, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    .line 276
    const-string v7, "APP"

    .line 277
    const-string v8, "__quick.none__"

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v9, "OEM_ACTION"

    const-string v10, ""

    const-string v11, "LEGACY"

    if-eqz v8, :cond_1

    :try_start_1
    const-string v7, "NONE"

    move-object p1, v10

    goto/16 :goto_2

    .line 278
    :cond_1
    const-string v8, "__quick.settings_stock__"

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    move-object p1, v10

    move-object v7, v11

    goto/16 :goto_2

    .line 279
    :cond_2
    const-string v8, "__quick."

    invoke-virtual {p1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 280
    nop

    .line 281
    move v0, v4

    :goto_0
    sget-object v8, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_PREFIX:[Ljava/lang/String;

    array-length v8, v8

    if-ge v0, v8, :cond_4

    sget-object v8, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_PREFIX:[Ljava/lang/String;

    aget-object v8, v8, v0

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 282
    const-string v7, "QUICK_ACTION"

    sget-object v8, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_VALUE:[Ljava/lang/String;

    aget-object v0, v8, v0

    move v8, v3

    goto :goto_1

    .line 281
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    move-object v0, p1

    move v8, v4

    .line 284
    :goto_1
    if-nez v8, :cond_5

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown pseudo key "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 285
    :cond_5
    move-object p1, v0

    goto :goto_2

    :cond_6
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    const-string v8, "__"

    invoke-virtual {p1, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 286
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x2

    invoke-virtual {p1, v0, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 287
    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->approvedOem(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 288
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unapproved OEM action "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    return v4

    .line 291
    :cond_7
    nop

    .line 292
    move-object v7, v9

    goto :goto_2

    :cond_8
    const-string v0, "[A-Za-z_][A-Za-z0-9_.]+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 293
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Rejected unknown selection "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    return v4

    .line 296
    :cond_9
    :goto_2
    const/16 v0, 0x2c4

    if-ne v5, v0, :cond_a

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a

    .line 297
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemKeyOwnership;->approvePtzBinding(Landroid/content/Context;)Z

    move-result v8

    if-nez v8, :cond_a

    .line 298
    const-string p0, "PTZ_BINDING_DENIED_UNVERIFIED_FIRMWARE"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    return v3

    .line 301
    :cond_a
    if-eq v5, v0, :cond_b

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->rememberBinding(Landroid/content/Context;I)V

    .line 302
    :cond_b
    const-string v0, "MEMC_CYCLE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v8, "value"

    const-string v10, "mode"

    if-nez v0, :cond_d

    :try_start_2
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_3

    .line 308
    :cond_c
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->prefix(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->prefix(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_4

    .line 303
    :cond_d
    :goto_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->prefix(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 304
    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->prefix(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1

    .line 305
    if-nez p1, :cond_e

    const-string p0, "REMOTE_BIND_COMMIT_FAILED MEMC"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 306
    :cond_e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "REMOTE_BIND_DURABLE MEMC_CYCLE button="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    nop

    .line 310
    :goto_4
    sput v4, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sput v4, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    .line 311
    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->sync(Landroid/content/Context;I)V

    .line 312
    new-instance p0, Ljava/util/ArrayList;

    sget-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->PAGE_ITEMS:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_10

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    .line 313
    if-eqz p1, :cond_f

    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->refreshPage(Ljava/lang/Object;)V

    .line 314
    :cond_f
    goto :goto_5

    .line 315
    :cond_10
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Saved "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " mode="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 316
    goto :goto_6

    :catch_0
    move-exception p0

    const-string p1, "Capture failed"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 317
    :goto_6
    return v3

    .line 271
    :cond_11
    :goto_7
    return v4
.end method

.method public static clearIfPicking(Ljava/lang/Object;)Z
    .locals 1

    .line 319
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "__quick.settings_stock__"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->captureSelection(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static click(Landroid/view/View;Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    const-string v0, "kotlin.jvm.functions.Function1"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 82
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setOnClickAction"

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->functionClick(Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;)Ljava/lang/Object;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    return-void
.end method

.method public static code(I)I
    .locals 0

    .line 53
    packed-switch p0, :pswitch_data_0

    return p0

    :pswitch_0
    const/16 p0, 0x2c8

    return p0

    :pswitch_1
    const/16 p0, 0x2ca

    return p0

    :pswitch_2
    const/16 p0, 0x2c9

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0xb8
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static compactSelectedPseudo(Landroid/content/Context;II)Ljava/lang/String;
    .locals 1

    .line 254
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    .line 255
    const-string p1, "NONE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string p2, "__quick.none__"

    if-eqz p1, :cond_0

    return-object p2

    .line 256
    :cond_0
    const-string p1, "LEGACY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p0, "__quick.settings_stock__"

    return-object p0

    .line 257
    :cond_1
    const-string p1, "OEM_ACTION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->approvedOem(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "__oem."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "__"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 258
    :cond_2
    const-string p1, "QUICK_ACTION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    :goto_0
    sget-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_VALUE:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_4

    .line 259
    sget-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_VALUE:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->QUICK_PREFIX:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0

    .line 258
    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 260
    :cond_4
    return-object p2
.end method

.method public static decoratePicker(Ljava/lang/Object;)V
    .locals 3

    .line 263
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->isPicking()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 265
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 266
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 267
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    invoke-static {v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->title(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    if-ne v2, v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s618:Ljava/lang/String;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s619:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 268
    :cond_2
    goto :goto_1

    :catch_0
    move-exception p0

    const-string v0, "JMGO-RemoteKeys"

    const-string v1, "Picker heading cannot be customized"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 269
    :goto_1
    return-void
.end method

.method private static dispatch(Landroid/content/Context;II)V
    .locals 7

    .line 520
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionAt:J

    sput p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionCode:I

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ACTION code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gesture="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO-RemoteKeys"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_gesture"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "dispatch"

    const-string v3, "remote"

    invoke-static {p0, v3, v0, v2}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    .line 524
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_g"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handler_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "remote_pipeline"

    invoke-static {p0, v6, v3, v5}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 526
    const-string v3, "LEGACY"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 527
    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    return-void

    .line 528
    :cond_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->legacy(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 529
    const-string v2, "com.jmgo.setting.clone"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 530
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->quickName(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 531
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->quick(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 532
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->openApp(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    :goto_0
    goto :goto_1

    .line 533
    :cond_3
    const-string v3, "QUICK_ACTION"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->quick(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 534
    :cond_4
    const-string v3, "OEM_ACTION"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-static {v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->approvedOem(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v0, 0x0

    invoke-static {p0, v0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;)V

    goto :goto_1

    .line 535
    :cond_5
    const-string v3, "APP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->openApp(Landroid/content/Context;Ljava/lang/String;)V

    .line 536
    :cond_6
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "handler_returned"

    invoke-static {p0, v6, p1, p2}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 538
    return-void
.end method

.method public static ensureSlots(Landroid/content/Context;)V
    .locals 6

    .line 368
    sget-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->CODES:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget v3, v0, v2

    const/16 v4, 0x2c4

    if-eq v3, v4, :cond_1

    const/4 v4, 0x1

    invoke-static {p0, v3, v4}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v4

    const-string v5, "LEGACY"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x2

    invoke-static {p0, v3, v4}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    :cond_0
    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->sync(Landroid/content/Context;I)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 369
    :cond_2
    return-void
.end method

.method private static functionClick(Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    const-string v0, "kotlin.jvm.functions.Function1"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    new-instance v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;)V

    invoke-static {v1, v0, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static getBinding(I)Ljava/lang/String;
    .locals 4

    .line 335
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.OemDlpBinderClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getString"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 336
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->slot(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 337
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v1, ""
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v1

    .line 338
    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DLP GET failed code "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "JMGO-RemoteKeys"

    invoke-static {v2, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static index(I)I
    .locals 2

    .line 54
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->CODES:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->CODES:[I

    aget v1, v1, v0

    if-ne v1, p0, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static isPicking()Z
    .locals 1

    .line 51
    sget v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    if-lez v0, :cond_0

    sget v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$attach$1(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 91
    check-cast p2, Landroid/view/View;

    invoke-static {p0, p2, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->openMenu(Ljava/lang/Object;Landroid/view/View;I)V

    return-void
.end method

.method static synthetic lambda$functionClick$0(Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 69
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "invoke"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 70
    if-eqz p3, :cond_0

    array-length p1, p3

    if-lez p1, :cond_0

    aget-object p1, p3, v1

    goto :goto_0

    :cond_0
    move-object p1, v2

    :goto_0
    invoke-interface {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;->execute(Ljava/lang/Object;)V

    .line 71
    const-string p0, "kotlin.Unit"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string p1, "INSTANCE"

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 73
    :cond_1
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "hashCode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 74
    :cond_2
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "RemoteButtonClick"

    return-object p0

    .line 75
    :cond_3
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p2, "equals"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    if-nez p3, :cond_4

    goto :goto_1

    :cond_4
    aget-object v2, p3, v1

    :goto_1
    if-ne p1, v2, :cond_5

    const/4 v1, 0x1

    :cond_5
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 76
    :cond_6
    return-object v2
.end method

.method static synthetic lambda$onKeyEvent$4(ILandroid/content/Context;)V
    .locals 2

    .line 444
    const-class v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;

    monitor-enter v0

    .line 445
    :try_start_0
    sget v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedCode:I

    if-ne v1, p0, :cond_0

    sget-boolean v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    sput-boolean v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z

    const/4 v1, 0x2

    invoke-static {p1, p0, v1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->dispatch(Landroid/content/Context;II)V

    .line 446
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static synthetic lambda$populatePage$2(Ljava/lang/Object;Landroid/content/Context;IILjava/lang/Object;)V
    .locals 0

    .line 148
    check-cast p4, Landroid/view/View;

    invoke-static {p0, p1, p4, p2, p3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->showPicker(Ljava/lang/Object;Landroid/content/Context;Landroid/view/View;II)V

    return-void
.end method

.method static synthetic lambda$showPicker$3(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    .line 238
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->captureSelection(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static legacy(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2

    .line 62
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "remote_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "_prior_binding"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static mode(Landroid/content/Context;II)Ljava/lang/String;
    .locals 1

    .line 60
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->prefix(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "mode"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "LEGACY"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized onKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)Z
    .locals 12

    const-class v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;

    monitor-enter v0

    .line 422
    const/4 v1, 0x0

    if-nez p1, :cond_0

    monitor-exit v0

    return v1

    .line 423
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-static {v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->code(I)I

    move-result v2

    .line 424
    const/16 v3, 0x2c4

    if-eq v2, v3, :cond_10

    invoke-static {v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v3

    if-gez v3, :cond_1

    goto/16 :goto_2

    .line 425
    :cond_1
    nop

    .line 426
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActualKeyAt:J

    sput v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActualKeyCode:I

    .line 427
    const-string v3, "JMGO-RemoteKeys"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "REAL_KEY code="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " action="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " repeat="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 428
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 427
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {p0, v2, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v6

    .line 430
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v7

    if-nez v7, :cond_2

    .line 431
    const-string v7, "JMGO-RemoteKeys"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "KEY_BINDING code="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " short="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " value="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 432
    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " long="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " value="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 433
    invoke-static {p0, v2, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 431
    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    :cond_2
    const-string v7, "LEGACY"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v7, "LEGACY"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v7, :cond_3

    monitor-exit v0

    return v1

    .line 436
    :cond_3
    :try_start_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v7

    .line 437
    const-wide/16 v8, 0x339

    if-nez v7, :cond_8

    .line 438
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_7

    sget p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedCode:I

    if-nez p1, :cond_7

    .line 439
    sput v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedCode:I

    sput-boolean v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z

    sput-boolean v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatHeld:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    sput-wide v10, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedAt:J

    .line 440
    sget-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;

    if-eqz p1, :cond_4

    sget-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 441
    :cond_4
    const-string p1, "LEGACY"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "NONE"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    :cond_5
    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatable(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 442
    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v2, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->beginAutoRepeat(Landroid/content/Context;ILjava/lang/String;)V

    goto :goto_0

    .line 443
    :cond_6
    const-string p1, "LEGACY"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    const-string p1, "NONE"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 444
    new-instance p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda1;

    invoke-direct {p1, v2, p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda1;-><init>(ILandroid/content/Context;)V

    sput-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;

    .line 447
    sget-object p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    sget-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;

    invoke-virtual {p0, p1, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 450
    :cond_7
    :goto_0
    monitor-exit v0

    return v3

    .line 452
    :cond_8
    if-eq v7, v3, :cond_a

    if-ne v7, v5, :cond_9

    goto :goto_1

    .line 464
    :cond_9
    monitor-exit v0

    return v3

    .line 453
    :cond_a
    :goto_1
    :try_start_2
    sget p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedCode:I

    if-ne p1, v2, :cond_f

    .line 454
    sget-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;

    if-eqz p1, :cond_b

    sget-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    sget-object v4, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 455
    :cond_b
    sget-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    if-eqz p1, :cond_c

    sget-object p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    sget-object v4, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 456
    :cond_c
    sget-boolean p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z

    if-nez p1, :cond_d

    const-string p1, "LEGACY"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    const-string p1, "NONE"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sget-wide v10, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedAt:J

    sub-long/2addr v6, v10

    cmp-long p1, v6, v8

    if-ltz p1, :cond_d

    .line 457
    sput-boolean v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z

    invoke-static {p0, v2, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->dispatch(Landroid/content/Context;II)V

    .line 459
    :cond_d
    sget-boolean p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z

    if-nez p1, :cond_e

    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->dispatch(Landroid/content/Context;II)V

    .line 460
    :cond_e
    sput v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedCode:I

    sput-boolean v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z

    sput-boolean v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatHeld:Z

    const/4 p0, 0x0

    sput-object p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    sput-object p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 462
    :cond_f
    monitor-exit v0

    return v3

    .line 424
    :cond_10
    :goto_2
    monitor-exit v0

    return v1

    .line 421
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private static openApp(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 551
    const-string v0, "JMGO-RemoteKeys"

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 552
    if-eqz v1, :cond_0

    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 553
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing app "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 557
    :goto_0
    goto :goto_1

    .line 554
    :catch_0
    move-exception v1

    .line 555
    const-string v2, "remote"

    const-string v3, "launch"

    invoke-static {p0, v2, v3, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 556
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Launch failed "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 558
    :goto_1
    return-void
.end method

.method private static openMenu(Ljava/lang/Object;Landroid/view/View;I)V
    .locals 8

    .line 109
    if-nez p1, :cond_0

    return-void

    .line 110
    :cond_0
    const/4 v0, 0x0

    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sput v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Opening submenu button="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO-RemoteKeys"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 114
    sput p2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    .line 115
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Opening submenu latch code="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    const-string v2, "com.jmgo.setting.module.ModuleView"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 117
    const-string v3, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 118
    const-string v4, "com.jmgo.setting.module.general.AppButton.CustomAppButtonCfg"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 119
    const-string v5, "com.jmgo.setting.recovery.RemoteButtonCfg"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 120
    const-class v6, Landroid/content/Context;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v4, v7}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v0, p0, v5}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 121
    const-string v4, "com.jmgo.setting.recovery.CustomMenuNavigation"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 122
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->uwb()Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "openFourthLevel"

    goto :goto_0

    :cond_1
    const-string v5, "openThirdLevel"

    .line 123
    :goto_0
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v2, v6}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p0, p1, v0, v3}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v2, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Submenu dispatched button="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    goto :goto_1

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot open key submenu "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 126
    :goto_1
    return-void
.end method

.method public static populatePage(Ljava/lang/Object;Landroid/view/View;)V
    .locals 17

    .line 129
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "JMGO-RemoteKeys"

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getRemoteCode"

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 130
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Populate submenu reported="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " latched="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget v6, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    invoke-static {v4}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v5

    if-gez v5, :cond_0

    sget v5, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    invoke-static {v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v5

    if-ltz v5, :cond_0

    sget v4, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    .line 132
    :cond_0
    invoke-static {v4}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v5

    if-ltz v5, :cond_8

    .line 133
    nop

    .line 134
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "page_title"

    const-string v7, "id"

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 135
    if-nez v5, :cond_1

    const v5, 0x7f0a045b

    .line 136
    :cond_1
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 137
    if-eqz v5, :cond_2

    invoke-static {v4}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->title(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    :cond_2
    const v5, 0x7f0a038f

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 139
    instance-of v5, v1, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_7

    .line 140
    check-cast v1, Landroid/widget/LinearLayout;

    .line 141
    const/4 v5, 0x2

    new-array v6, v5, [Landroid/view/View;

    .line 142
    const/4 v7, 0x1

    move v8, v7

    :goto_0
    if-gt v8, v5, :cond_5

    .line 143
    nop

    .line 144
    const-string v9, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    .line 145
    const-class v10, Landroid/content/Context;

    filled-new-array {v10}, [Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v10

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/View;

    .line 146
    if-ne v8, v7, :cond_3

    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s564:Ljava/lang/String;

    goto :goto_1

    :cond_3
    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s563:Ljava/lang/String;

    .line 147
    :goto_1
    const-string v12, "buildButton"

    const-class v13, Ljava/lang/String;

    const-class v14, Ljava/lang/String;

    const-class v15, Ljava/lang/String;

    const-string v16, "kotlin.jvm.functions.Function1"

    invoke-static/range {v16 .. v16}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    filled-new-array {v13, v14, v15, v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v9, v12, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    const-string v12, "button"

    const-string v13, " "

    new-instance v14, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;

    invoke-direct {v14, v0, v3, v4, v8}, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Object;Landroid/content/Context;II)V

    .line 148
    invoke-static {v14}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->functionClick(Lcom/jmgo/setting/recovery/RemoteKeyBridge$Action;)Ljava/lang/Object;

    move-result-object v14

    filled-new-array {v12, v11, v13, v14}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    const-string v5, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v11, "addConfigItem"

    const-class v12, Landroid/widget/LinearLayout;

    filled-new-array {v12, v9}, [Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v5, v11, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    filled-new-array {v1, v10}, [Ljava/lang/Object;

    move-result-object v9

    const/4 v11, 0x0

    invoke-virtual {v5, v11, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    if-ne v8, v7, :cond_4

    const v5, 0x7f0a06f0

    goto :goto_2

    :cond_4
    const v5, 0x7f0a06ee

    :goto_2
    invoke-virtual {v10, v5}, Landroid/view/View;->setId(I)V

    .line 151
    add-int/lit8 v5, v8, -0x1

    aput-object v10, v6, v5

    .line 142
    add-int/lit8 v8, v8, 0x1

    const/4 v5, 0x2

    goto :goto_0

    .line 154
    :cond_5
    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->PAGE_ITEMS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    invoke-static/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->refreshPage(Ljava/lang/Object;)V

    .line 156
    const/4 v0, 0x0

    aget-object v1, v6, v0

    if-eqz v1, :cond_6

    aget-object v0, v6, v0

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 157
    :cond_6
    goto :goto_3

    .line 139
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "native language_group not found"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 132
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown programmable button "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 157
    :catch_0
    move-exception v0

    const-string v1, "Cannot build remote key submenu"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 158
    :goto_3
    return-void
.end method

.method private static pref(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 59
    const-string v0, "setting_config"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static prefix(II)Ljava/lang/String;
    .locals 5

    .line 56
    const/16 v0, 0x2c4

    const-string v1, "short_"

    const-string v2, "long_"

    const/4 v3, 0x1

    if-ne p0, v0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ptz708_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-ne p1, v3, :cond_1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "remote_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-ne p1, v3, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static quick(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 540
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/PhoneTransferShortcut;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 541
    :cond_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->dispatch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 542
    :cond_1
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.QuickActionExecutor"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "executeAction"

    const-class v2, Landroid/content/Context;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    .line 543
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 547
    goto :goto_0

    .line 544
    :catch_0
    move-exception v0

    .line 545
    const-string v1, "remote"

    const-string v2, "quick"

    invoke-static {p0, v1, v2, v0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 546
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Quick action failed "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO-RemoteKeys"

    invoke-static {p1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 548
    :goto_0
    return-void
.end method

.method private static quickName(I)Ljava/lang/String;
    .locals 0

    .line 64
    packed-switch p0, :pswitch_data_0

    const-string p0, ""

    return-object p0

    :pswitch_0
    const-string p0, "quick_yellow_action"

    return-object p0

    :pswitch_1
    const-string p0, "quick_green_action"

    return-object p0

    :pswitch_2
    const-string p0, "quick_blue_action"

    return-object p0

    :pswitch_3
    const-string p0, "quick_cast_action"

    return-object p0

    :pswitch_4
    const-string p0, "quick_karaoke_action"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x2c6
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static declared-synchronized recoverRecentStockCustom(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 13

    const-class v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;

    monitor-enter v0

    .line 472
    nop

    .line 473
    :try_start_0
    const-string v1, "com.jmgo.action.CUSTOM_APP_BLUE"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/16 v1, 0x2c8

    goto :goto_0

    .line 474
    :cond_0
    const-string v1, "com.jmgo.action.CUSTOM_APP_GREEN"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x2c9

    goto :goto_0

    .line 475
    :cond_1
    const-string v1, "com.jmgo.action.CUSTOM_APP_YELLOW"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    const/16 v1, 0x2ca

    goto :goto_0

    :cond_2
    move v1, v2

    .line 476
    :goto_0
    if-nez v1, :cond_3

    monitor-exit v0

    return v2

    .line 477
    :cond_3
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 478
    sget-wide v5, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActualKeyAt:J

    sub-long v5, v3, v5

    .line 479
    sget-wide v7, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionAt:J

    sub-long/2addr v3, v7

    .line 484
    sget v7, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActualKeyCode:I

    const/4 v8, 0x1

    const-wide/16 v9, 0x0

    if-ne v7, v1, :cond_4

    cmp-long v7, v5, v9

    if-ltz v7, :cond_4

    const-wide/16 v11, 0x1770

    cmp-long v7, v5, v11

    if-gtz v7, :cond_4

    move v7, v8

    goto :goto_1

    :cond_4
    move v7, v2

    .line 485
    :goto_1
    sget v11, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionCode:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v11, v1, :cond_5

    cmp-long v9, v3, v9

    if-ltz v9, :cond_5

    const-wide/16 v9, 0xdac

    cmp-long v9, v3, v9

    if-gtz v9, :cond_5

    goto :goto_2

    :cond_5
    move v8, v2

    .line 486
    :goto_2
    if-nez v7, :cond_6

    if-nez v8, :cond_6

    monitor-exit v0

    return v2

    .line 487
    :cond_6
    :try_start_2
    const-string v2, "JMGO-RemoteKeys"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "HIGH_PRIORITY_OEM_BINDING: key="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, " physical="

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " shortAction="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " keyAge="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " actionAge="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->recoverStockCustom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return p0

    .line 471
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static declared-synchronized recoverStockCustom(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 10

    const-class v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;

    monitor-enter v0

    .line 493
    nop

    .line 494
    :try_start_0
    const-string v1, "com.jmgo.action.CUSTOM_APP_BLUE"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/16 v1, 0x2c8

    goto :goto_0

    .line 495
    :cond_0
    const-string v1, "com.jmgo.action.CUSTOM_APP_GREEN"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x2c9

    goto :goto_0

    .line 496
    :cond_1
    const-string v1, "com.jmgo.action.CUSTOM_APP_YELLOW"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    const/16 v1, 0x2ca

    goto :goto_0

    :cond_2
    move v1, v2

    .line 497
    :goto_0
    if-nez v1, :cond_3

    monitor-exit v0

    return v2

    .line 498
    :cond_3
    :try_start_1
    const-string v3, "LEGACY"

    const/4 v4, 0x1

    invoke-static {p0, v1, v4}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x2

    if-eqz v3, :cond_4

    const-string v3, "LEGACY"

    invoke-static {p0, v1, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_4

    monitor-exit v0

    return v2

    .line 499
    :cond_4
    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 502
    sget-wide v6, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastRecoverAt:J

    sub-long v6, v2, v6

    const-wide/16 v8, 0x708

    cmp-long v6, v6, v8

    if-lez v6, :cond_7

    .line 503
    sput-wide v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastRecoverAt:J

    .line 504
    const-string v6, "JMGO-RemoteKeys"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unexpected OEM binding page action="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v7, " realKeyAge="

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-wide v7, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActualKeyAt:J

    sub-long v7, v2, v7

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v7, " lastExecutedAge="

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-wide v7, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionAt:J

    sub-long v7, v2, v7

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->sync(Landroid/content/Context;I)V

    .line 507
    sget p1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionCode:I

    if-ne p1, v1, :cond_5

    sget-wide v6, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lastActionAt:J

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x960

    cmp-long p1, v2, v6

    if-gez p1, :cond_5

    .line 508
    const-string p0, "JMGO-RemoteKeys"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM recovery suppressed duplicate action "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 509
    :cond_5
    const-string p1, "LEGACY"

    invoke-static {p0, v1, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "NONE"

    invoke-static {p0, v1, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 510
    const-string p1, "JMGO-RemoteKeys"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OEM long-press binding dialog replaced with configured LONG "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    invoke-static {p0, v1, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->dispatch(Landroid/content/Context;II)V

    goto :goto_1

    .line 514
    :cond_6
    const-string p0, "JMGO-RemoteKeys"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM long-press binding dialog suppressed, no LONG action "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 517
    :cond_7
    :goto_1
    monitor-exit v0

    return v4

    .line 492
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static refreshPage(Ljava/lang/Object;)V
    .locals 7

    .line 160
    const-string v0, "JMGO-RemoteKeys"

    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->PAGE_ITEMS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/view/View;

    .line 161
    if-nez v1, :cond_0

    return-void

    .line 163
    :cond_0
    :try_start_0
    const-string v2, "getRemoteCode"

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 164
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Refresh submenu reported="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " latched="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v2

    if-gez v2, :cond_1

    sget v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    invoke-static {v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v2

    if-ltz v2, :cond_1

    sget p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    .line 166
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v2

    if-ltz v2, :cond_4

    .line 167
    const/4 v2, 0x1

    :goto_0
    const/4 v3, 0x2

    if-gt v2, v3, :cond_3

    .line 168
    add-int/lit8 v3, v2, -0x1

    aget-object v3, v1, v3

    .line 169
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "setValueString"

    const-class v6, Ljava/lang/String;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 170
    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, p0, v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->summary(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 172
    :cond_3
    goto :goto_1

    .line 166
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Refresh without valid button"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 172
    :catch_0
    move-exception p0

    const-string v1, "Refresh remote summary failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 173
    :goto_1
    return-void
.end method

.method private static rememberBinding(Landroid/content/Context;I)V
    .locals 4

    .line 348
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remote_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_prior_binding"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 349
    :cond_0
    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->getBinding(I)Ljava/lang/String;

    move-result-object v0

    .line 350
    if-nez v0, :cond_1

    return-void

    .line 351
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 352
    return-void
.end method

.method public static repeatInterval(Ljava/lang/String;)J
    .locals 3

    .line 391
    const-string v0, "APERTURE_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v1, 0x5aa

    if-eqz v0, :cond_0

    return-wide v1

    .line 392
    :cond_0
    const-string v0, "SMART_BRIGHTNESS_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-wide v1

    .line 393
    :cond_1
    const-wide/16 v0, 0x28a

    return-wide v0
.end method

.method static repeatStep(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 397
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SerialLightController;->dispatchRepeat(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->quick(Landroid/content/Context;Ljava/lang/String;)V

    .line 398
    :cond_0
    return-void
.end method

.method public static repeatable(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 385
    const-string v0, "QUICK_ACTION"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 386
    :cond_0
    const-string p0, "BRIGHTNESS_UP"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "BRIGHTNESS_DOWN"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 387
    const-string p0, "APERTURE_UP"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "APERTURE_DOWN"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 388
    const-string p0, "SMART_BRIGHTNESS_UP"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "SMART_BRIGHTNESS_DOWN"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 386
    :cond_2
    return v0
.end method

.method public static declared-synchronized restoreSlotsOnStop(Landroid/content/Context;)V
    .locals 8

    const-class v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;

    monitor-enter v0

    .line 371
    :try_start_0
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->stop()V

    .line 372
    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->CODES:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget v4, v1, v3

    .line 373
    const/16 v5, 0x2c4

    if-ne v4, v5, :cond_0

    goto :goto_1

    .line 374
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "remote_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "_prior_binding"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 375
    :cond_1
    const-string v5, "com.jmgo.setting.clone"

    invoke-static {v4}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->getBinding(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->legacy(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->setBinding(ILjava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 372
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 377
    :cond_3
    monitor-exit v0

    return-void

    .line 370
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static setBinding(ILjava/lang/String;)Z
    .locals 4

    .line 342
    :try_start_0
    const-string v0, "com.jmgo.setting.recovery.OemDlpBinderClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setString"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    .line 343
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->slot(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 344
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 345
    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DLP SET failed code "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "JMGO-RemoteKeys"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static showPicker(Ljava/lang/Object;Landroid/content/Context;Landroid/view/View;II)V
    .locals 13

    .line 211
    move-object v1, p1

    move/from16 v7, p4

    const-string v8, " gesture="

    const-string v9, "JMGO-RemoteKeys"

    const/4 v10, 0x0

    :try_start_0
    invoke-static/range {p3 .. p3}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v0

    if-gez v0, :cond_0

    sget v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v0

    if-ltz v0, :cond_0

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Picker lost button code="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v2, p3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; recover="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    sget v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeMenuCode:I

    move v11, v0

    goto :goto_0

    .line 211
    :cond_0
    move/from16 v2, p3

    .line 215
    move v11, v2

    :goto_0
    invoke-static {v11}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v0

    if-ltz v0, :cond_6

    .line 216
    sput v11, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sput v7, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Picker begin button="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    const-string v0, "getOperator"

    move-object v2, p0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getData"

    invoke-static {v0, v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 219
    if-eqz v0, :cond_2

    if-eqz p2, :cond_2

    .line 220
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->uwb()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "setMFifthVIewItemId"

    goto :goto_1

    :cond_1
    const-string v2, "setMFourthVIewItemId"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 221
    :goto_1
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    :try_start_2
    const-string v0, "Focus tracking unavailable"

    invoke-static {v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    :cond_2
    :goto_2
    const-string v0, "com.jmgo.setting.module.general.AppButton.CustomAppButtonData"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 224
    const-string v2, "Companion"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 225
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getInstance"

    const-class v6, Landroid/content/Context;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 226
    const-string v4, "setEnterBindStyle"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    const-string v4, "setCurrentDlpIndex"

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    const-string v4, "setSettingsShortPickerMode"

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    const-string v4, "setSettingsLongPickerMode"

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    const-string v4, "com.jmgo.setting.module.general.AppButton.CustomAppButtonData$ButtonMode"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 231
    const-string v6, "changeCurrentAppBindButton"

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v0, v6, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v6, "BLUE"

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    const-string v0, "APP"

    invoke-static {p1, v11, v7}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 235
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PICKER_CUSTOM_ONLY code="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    invoke-static {v11}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->title(I)Ljava/lang/String;

    move-result-object v3

    if-ne v7, v5, :cond_3

    const/4 v4, 0x1

    goto :goto_3

    :cond_3
    move v4, v10

    .line 237
    :goto_3
    if-eqz v0, :cond_4

    invoke-static {p1, v11, v7}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :cond_4
    invoke-static {p1, v11, v7}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->compactSelectedPseudo(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v5

    :goto_4
    new-instance v6, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda4;

    invoke-direct {v6, v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Object;)V

    .line 236
    move-object v1, p1

    move-object v2, v3

    move v3, v4

    move-object v4, v5

    move v5, v0

    invoke-static/range {v1 .. v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->show(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;ZLcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PICKER_CUSTOM_SHOWN code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    return-void

    .line 243
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PICKER_CUSTOM_FAILED code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    sput v10, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sput v10, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    .line 245
    goto :goto_5

    .line 215
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Picker without valid button"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 245
    :catch_1
    move-exception v0

    const-string v1, "Cannot open picker"

    invoke-static {v9, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sput v10, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeCode:I

    sput v10, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->activeGesture:I

    .line 246
    :goto_5
    return-void
.end method

.method private static slot(I)I
    .locals 0

    .line 63
    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/16 p0, 0x2f4

    return p0

    :pswitch_1
    const/16 p0, 0x2f3

    return p0

    :pswitch_2
    const/16 p0, 0x2f2

    return p0

    :pswitch_3
    const/16 p0, 0x2f1

    return p0

    :pswitch_4
    const/16 p0, 0x2f0

    return p0

    :pswitch_data_0
    .packed-switch 0x2c6
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static declared-synchronized stop()V
    .locals 3

    const-class v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;

    monitor-enter v0

    .line 379
    :try_start_0
    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    sget-object v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 380
    :cond_0
    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->H:Landroid/os/Handler;

    sget-object v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 381
    :cond_1
    const/4 v1, 0x0

    sput-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatTask:Ljava/lang/Runnable;

    const/4 v2, 0x0

    sput-boolean v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->repeatHeld:Z

    sput v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pressedCode:I

    sput-object v1, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longTask:Ljava/lang/Runnable;

    sput-boolean v2, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->longDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 382
    monitor-exit v0

    return-void

    .line 378
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static summary(Landroid/content/Context;II)Ljava/lang/String;
    .locals 4

    .line 175
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->value(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v1

    .line 176
    const-string v2, "OEM_ACTION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 177
    invoke-static {v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object p0

    .line 178
    if-nez p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "OEM: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    :goto_0
    return-object p0

    .line 180
    :cond_1
    const-string v2, "QUICK_ACTION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 181
    const-string p1, "SOUND_"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {v1}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 182
    :cond_2
    const-string p1, "AIRMOUSE_TOGGLE"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s37:Ljava/lang/String;

    return-object p0

    .line 183
    :cond_3
    const-string p1, "OPEN_COMPACT"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s620:Ljava/lang/String;

    return-object p0

    .line 184
    :cond_4
    const-string p1, "OPEN_FULL"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s61:Ljava/lang/String;

    return-object p0

    .line 185
    :cond_5
    const-string p1, "BRIGHTNESS_UP"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s55:Ljava/lang/String;

    return-object p0

    .line 186
    :cond_6
    const-string p1, "MEMC_CYCLE"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s2:Ljava/lang/String;

    return-object p0

    .line 187
    :cond_7
    const-string p1, "BRIGHTNESS_DOWN"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s56:Ljava/lang/String;

    return-object p0

    .line 188
    :cond_8
    const-string p1, "APERTURE_UP"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s57:Ljava/lang/String;

    return-object p0

    .line 189
    :cond_9
    const-string p1, "APERTURE_DOWN"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s58:Ljava/lang/String;

    return-object p0

    .line 191
    :cond_a
    :try_start_0
    const-string p1, "com.jmgo.setting.recovery.QuickActionPicker"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string p2, "resolveActionLabel"

    const-class v0, Landroid/content/Context;

    const-class v2, Ljava/lang/String;

    filled-new-array {v0, v2}, [Ljava/lang/Class;

    move-result-object v0

    .line 192
    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 193
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 194
    :cond_b
    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "JMGO-RemoteKeys"

    const-string p2, "Cannot localize action"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 195
    :goto_1
    const/16 p0, 0x5f

    const/16 p1, 0x20

    invoke-virtual {v1, p0, p1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 197
    :cond_c
    const-string v2, "NONE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s6:Ljava/lang/String;

    if-eqz v2, :cond_d

    return-object v3

    .line 198
    :cond_d
    const-string v2, "APP"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 199
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p0, v1, p2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    .line 200
    :catch_1
    move-exception p0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_e

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s621:Ljava/lang/String;

    :cond_e
    return-object v1

    .line 202
    :cond_f
    const/4 v0, 0x2

    const/16 v1, 0x2c4

    if-ne p1, v1, :cond_12

    .line 203
    const/4 p1, 0x1

    if-ne p2, p1, :cond_10

    goto :goto_2

    :cond_10
    move v0, p1

    :goto_2
    invoke-static {p0, v1, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    const-string p1, "LEGACY"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s622:Ljava/lang/String;

    return-object p0

    .line 204
    :cond_11
    return-object v3

    .line 206
    :cond_12
    if-ne p2, v0, :cond_13

    return-object v3

    .line 207
    :cond_13
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s623:Ljava/lang/String;

    return-object p0
.end method

.method public static sync(Landroid/content/Context;I)V
    .locals 5

    .line 354
    const/16 v0, 0x2c4

    if-ne p1, v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/Ptz708Bridge;->syncPtzService(Landroid/content/Context;)V

    return-void

    .line 355
    :cond_0
    const-string v0, "REMOTE_DLP_BINDING"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/PortabilityHardwareGate;->allowHardwareAction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 356
    :cond_1
    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_2

    return-void

    .line 357
    :cond_2
    invoke-static {p0, p1, v1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v0

    const-string v2, "LEGACY"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x2

    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->mode(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    .line 358
    :cond_4
    :goto_0
    const-string v0, "JMGO-RemoteKeys"

    const-string v2, "com.jmgo.setting.clone"

    if-eqz v1, :cond_5

    .line 359
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->rememberBinding(Landroid/content/Context;I)V

    .line 360
    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->getBinding(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    invoke-static {p1, v2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->setBinding(ILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DLP takeover failed "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 361
    :cond_5
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "remote_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_prior_binding"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 362
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->legacy(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    .line 363
    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->getBinding(I)Ljava/lang/String;

    move-result-object v1

    .line 364
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {p1, p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->setBinding(ILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DLP restore failed "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    :cond_6
    :goto_1
    return-void
.end method

.method private static title(I)Ljava/lang/String;
    .locals 1

    .line 55
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->index(I)I

    move-result p0

    if-ltz p0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->NAMES:[Ljava/lang/String;

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s624:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method private static uwb()Z
    .locals 6

    .line 103
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.jmgo.setting.module.general.GeneralPage"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 104
    const-string v2, "Companion"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 105
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getHasUwbSettings"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 106
    :catch_0
    move-exception v1

    return v0
.end method

.method private static value(Landroid/content/Context;II)Ljava/lang/String;
    .locals 1

    .line 61
    invoke-static {p0}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->pref(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->prefix(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "value"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, ""

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
