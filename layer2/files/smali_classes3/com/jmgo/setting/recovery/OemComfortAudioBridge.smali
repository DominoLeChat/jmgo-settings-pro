.class public final Lcom/jmgo/setting/recovery/OemComfortAudioBridge;
.super Ljava/lang/Object;
.source "OemComfortAudioBridge.java"


# static fields
.field private static final ID_GET_DIALOGUE:I = 0x42a

.field private static final ID_SET_DIALOGUE:I = 0x42

.field private static final TAG:Ljava/lang/String; = "JMGO_COMFORT_OEM"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 208
    const-string v0, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 209
    const-string v1, "kotlin.jvm.functions.Function2"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 210
    const-string v2, "kotlin.Unit"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "INSTANCE"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 211
    const-class v2, Landroid/content/Context;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 212
    const/4 v4, 0x1

    new-array v5, v4, [Z

    const/4 v4, 0x0

    aput-boolean v4, v5, v4

    .line 213
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v10

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v11

    new-instance v12, Lcom/jmgo/setting/recovery/OemComfortAudioBridge$$ExternalSyntheticLambda0;

    move-object v4, v12

    move-object v7, p0

    move v8, p2

    move-object v9, v2

    invoke-direct/range {v4 .. v9}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge$$ExternalSyntheticLambda0;-><init>([ZLjava/lang/Object;Landroid/content/Context;ZLjava/lang/Object;)V

    invoke-static {v10, v11, v12}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v4

    .line 236
    const-class v5, Ljava/lang/String;

    const-class v6, Ljava/lang/String;

    filled-new-array {v5, v6, v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v5, "buildToggle"

    invoke-virtual {v0, v5, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 237
    if-eqz p2, :cond_0

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s446:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s447:Ljava/lang/String;

    :goto_0
    const-string v6, "toggle"

    filled-new-array {v6, v5, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    :try_start_0
    const-string v1, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "showPopString"

    const-class v5, Landroid/view/View;

    const-class v6, Ljava/lang/String;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    .line 240
    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 241
    if-eqz p2, :cond_1

    .line 242
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s448:Ljava/lang/String;

    goto :goto_1

    .line 243
    :cond_1
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s449:Ljava/lang/String;

    :goto_1
    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 241
    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 244
    :catchall_0
    move-exception v1

    :goto_2
    nop

    .line 245
    instance-of v1, v2, Landroid/view/View;

    if-eqz v1, :cond_3

    .line 246
    move-object v1, v2

    check-cast v1, Landroid/view/View;

    if-eqz p2, :cond_2

    const-string v4, "settings_plus_dialogue"

    goto :goto_3

    :cond_2
    const-string v4, "settings_plus_night"

    :goto_3
    invoke-virtual {v1, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 248
    :cond_3
    const-string v1, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v4, Landroid/widget/LinearLayout;

    filled-new-array {v4, v0}, [Ljava/lang/Class;

    move-result-object v0

    .line 249
    const-string v4, "addConfigItem"

    invoke-virtual {v1, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    .line 250
    invoke-virtual {v0, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    invoke-static {v2, p0, p2}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->refresh(Ljava/lang/Object;Landroid/content/Context;Z)V

    .line 252
    return-void
.end method

.method private static addNativeDialogue(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 256
    const-string v0, "com.jmgo.setting.widget.ConfigItem"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 257
    const-string v1, "kotlin.jvm.functions.Function1"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 258
    const-string v2, "kotlin.Unit"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "INSTANCE"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 259
    const-class v4, Landroid/content/Context;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 260
    invoke-static {}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->read()I

    move-result v5

    .line 261
    if-ltz v5, :cond_0

    const/4 v6, 0x4

    if-ge v5, v6, :cond_0

    .line 262
    sget-object v6, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->LEVELS:[Ljava/lang/String;

    aget-object v6, v6, v5

    goto :goto_0

    :cond_0
    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s450:Ljava/lang/String;

    .line 263
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v8

    new-instance v9, Lcom/jmgo/setting/recovery/OemComfortAudioBridge$$ExternalSyntheticLambda1;

    invoke-direct {v9, p0, v4, v2}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v7, v8, v9}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v2

    .line 274
    const-class v7, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    const-class v9, Ljava/lang/String;

    filled-new-array {v7, v8, v9, v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v7, "buildButton"

    invoke-virtual {v0, v7, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v7, "button"

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s446:Ljava/lang/String;

    filled-new-array {v7, v8, v6, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 276
    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    move-object v1, v4

    check-cast v1, Landroid/view/View;

    const-string v2, "settings_plus_dialogue"

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 278
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->supported(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    const v2, 0x3f0ccccd    # 0.55f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 280
    :cond_1
    :try_start_0
    const-string v1, "com.jmgo.setting.widget.ConfigItemKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showPopString"

    const-class v6, Landroid/view/View;

    const-class v7, Ljava/lang/String;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    .line 281
    invoke-virtual {v1, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s451:Ljava/lang/String;

    filled-new-array {v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 282
    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 286
    :catchall_0
    move-exception v1

    :goto_1
    nop

    .line 287
    const-string v1, "com.jmgo.setting.utils.ViewExtKt"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Landroid/widget/LinearLayout;

    filled-new-array {v2, v0}, [Ljava/lang/Class;

    move-result-object v0

    .line 288
    const-string v2, "addConfigItem"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1, v4}, [Ljava/lang/Object;

    move-result-object p1

    .line 289
    invoke-virtual {v0, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AUDIODE_LEVEL_ROW_ADDED current="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " supported="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 291
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NativeDialogueBridge;->supported(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 290
    const-string p1, "JMGO_COMFORT_OEM"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    return-void
.end method

.method private static advertised(Z)Z
    .locals 2

    .line 34
    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 35
    :cond_0
    invoke-static {}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->options()Ljava/lang/String;

    move-result-object v0

    .line 36
    if-eqz p0, :cond_1

    const-string p0, "audioDE"

    goto :goto_0

    :cond_1
    const-string p0, "dtsDrc"

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private static api(Landroid/content/Context;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 68
    const-string v0, "com.jmgo.systemlibrary.tv.ApiSoundManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 69
    const-class v1, Landroid/content/Context;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 70
    if-eqz p0, :cond_0

    .line 71
    return-object p0

    .line 70
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "OEM sound provider absent"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static attach(Landroid/content/Context;Landroid/widget/LinearLayout;)Z
    .locals 5

    .line 295
    const-string v0, "JMGO_COMFORT_OEM"

    const-string v1, "KD11CN"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 297
    :cond_0
    const/4 v1, 0x1

    :try_start_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->addNativeDialogue(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 298
    invoke-static {p0, p1, v2}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->add(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    .line 299
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "COMFORT_ROWS_ATTACHED voiceAdvertised="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " drcAdvertised="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 300
    invoke-static {v2}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " routeSpeaker="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 299
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 301
    return v1

    .line 302
    :catchall_0
    move-exception p0

    .line 303
    const-string v3, "COMFORT_ATTACH_FAILED"

    invoke-static {v0, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    sub-int/2addr p0, v1

    :goto_0
    if-ltz p0, :cond_3

    .line 306
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 307
    const-string v1, "settings_plus_dialogue"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "settings_plus_night"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 308
    :cond_1
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 305
    :cond_2
    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    .line 310
    :cond_3
    return v2
.end method

.method private static available(Landroid/content/Context;Z)Z
    .locals 3

    .line 159
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->speakerOnly(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 160
    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v2

    if-nez v2, :cond_1

    .line 161
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->presenceSupported(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 162
    :cond_1
    if-nez p1, :cond_5

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v2

    if-nez v2, :cond_5

    .line 163
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->available(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 164
    invoke-static {}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->getLastStatus()Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    move-result-object p1

    iget-boolean p1, p1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    if-eqz p1, :cond_2

    .line 165
    invoke-static {}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->getLastStatus()Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    move-result-object p1

    iget-boolean p1, p1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcSupported:Z

    if-nez p1, :cond_3

    .line 166
    :cond_2
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->supported(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    move v1, v0

    .line 163
    :cond_4
    return v1

    .line 167
    :cond_5
    invoke-static {p1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->read(Landroid/content/Context;Z)I

    move-result p0

    if-ltz p0, :cond_6

    move v1, v0

    :cond_6
    return v1
.end method

.method private static change(Landroid/content/Context;ZZ)Z
    .locals 7

    .line 174
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->available(Landroid/content/Context;Z)Z

    move-result v0

    const-string v1, "JMGO_COMFORT_OEM"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 175
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "FEATURE_UNAVAILABLE dialogue="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    return v2

    .line 178
    :cond_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->read(Landroid/content/Context;Z)I

    move-result v0

    .line 179
    if-gez v0, :cond_1

    return v2

    .line 180
    :cond_1
    const/4 v3, 0x1

    if-eqz p2, :cond_3

    if-eqz p1, :cond_2

    invoke-static {v3}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x2

    goto :goto_0

    :cond_2
    move v4, v3

    goto :goto_0

    :cond_3
    move v4, v2

    .line 181
    :goto_0
    if-lez v0, :cond_4

    move v5, v3

    goto :goto_1

    :cond_4
    move v5, v2

    :goto_1
    if-ne v5, p2, :cond_5

    return v3

    .line 182
    :cond_5
    invoke-static {p0, p1, v4}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->write(Landroid/content/Context;ZI)Z

    move-result p2

    .line 183
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->read(Landroid/content/Context;Z)I

    move-result v5

    .line 184
    if-eqz p2, :cond_7

    if-eq v5, v4, :cond_6

    goto :goto_2

    .line 193
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "COMFORT_APPLIED dialogue="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " from="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " to="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    return v3

    .line 185
    :cond_7
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "READBACK_FAIL dialogue="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " requested="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " actual="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " setter="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    if-eq v5, v0, :cond_8

    if-ltz v5, :cond_8

    .line 188
    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->write(Landroid/content/Context;ZI)Z

    .line 189
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ROLLBACK_READ="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->read(Landroid/content/Context;Z)I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :cond_8
    return v2
.end method

.method private static enabled(Landroid/content/Context;Z)Z
    .locals 1

    .line 170
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->available(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->read(Landroid/content/Context;Z)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$add$0([ZLjava/lang/Object;Landroid/content/Context;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 215
    const-string v0, "invoke"

    invoke-virtual {p6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 216
    aget-boolean p5, p0, v2

    if-eqz p5, :cond_0

    return-object p1

    .line 217
    :cond_0
    aput-boolean v1, p0, v2

    .line 219
    if-eqz p7, :cond_1

    :try_start_0
    array-length p5, p7

    if-le p5, v1, :cond_1

    sget-object p5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object p6, p7, v1

    .line 220
    invoke-virtual {p5, p6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_1

    move p5, v1

    goto :goto_0

    .line 228
    :catchall_0
    move-exception p1

    goto :goto_2

    .line 220
    :cond_1
    move p5, v2

    .line 221
    :goto_0
    invoke-static {p2, p3, p5}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->change(Landroid/content/Context;ZZ)Z

    move-result p5

    if-nez p5, :cond_3

    .line 222
    nop

    .line 223
    if-eqz p3, :cond_2

    sget-object p5, Lcom/jmgo/setting/plus/Tr;->s452:Ljava/lang/String;

    goto :goto_1

    .line 224
    :cond_2
    sget-object p5, Lcom/jmgo/setting/plus/Tr;->s453:Ljava/lang/String;

    :goto_1
    nop

    .line 222
    invoke-static {p2, p5, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p5

    .line 225
    invoke-virtual {p5}, Landroid/widget/Toast;->show()V

    .line 227
    :cond_3
    invoke-static {p4, p2, p3}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->refresh(Ljava/lang/Object;Landroid/content/Context;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 228
    aput-boolean v2, p0, v2

    .line 229
    return-object p1

    .line 228
    :goto_2
    aput-boolean v2, p0, v2

    throw p1

    .line 231
    :cond_4
    const-string p0, "hashCode"

    invoke-virtual {p6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {p5}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 232
    :cond_5
    const-string p0, "equals"

    invoke-virtual {p6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 233
    if-eqz p7, :cond_6

    array-length p0, p7

    if-lez p0, :cond_6

    aget-object p0, p7, v2

    if-ne p5, p0, :cond_6

    goto :goto_3

    :cond_6
    move v1, v2

    :goto_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 234
    :cond_7
    const-string p0, "JMGO OEM comfort toggle"

    return-object p0
.end method

.method static synthetic lambda$addNativeDialogue$1(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 265
    const-string v0, "invoke"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 266
    check-cast p1, Landroid/view/View;

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showNativeDialogueLevels(Landroid/content/Context;Landroid/view/View;)V

    .line 267
    return-object p2

    .line 269
    :cond_0
    const-string p0, "hashCode"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 270
    :cond_1
    const-string p0, "equals"

    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 271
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

    .line 272
    :cond_3
    const-string p0, "JMGO native four-level dialogue"

    return-object p0
.end method

.method static nativeSpeakerRoute(Landroid/content/Context;)Z
    .locals 0

    .line 65
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->speakerOnly(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static options()Ljava/lang/String;
    .locals 4

    .line 27
    :try_start_0
    const-string v0, "com.jmgo.setting.ConfigParseKt"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 28
    const-string v1, "parseAudioOption"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 29
    :catchall_0
    move-exception v0

    const-string v1, "JMGO_COMFORT_OEM"

    const-string v2, "AUDIO_OPTIONS_UNAVAILABLE"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, ""

    return-object v0
.end method

.method private static read(Landroid/content/Context;Z)I
    .locals 6

    .line 74
    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 75
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->presenceEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 78
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_3

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v2

    if-nez v2, :cond_3

    .line 79
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->isEnabled(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 80
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->isNightEnabled(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->enabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    .line 82
    :cond_1
    return v1

    .line 81
    :cond_2
    :goto_0
    return v0

    .line 85
    :cond_3
    const/4 v2, -0x1

    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->api(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    .line 86
    if-eqz p1, :cond_4

    .line 87
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getId"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    goto :goto_1

    .line 88
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getDrcDts"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 89
    :goto_1
    if-eqz p1, :cond_5

    .line 90
    const/16 v1, 0x42a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_2

    .line 91
    :cond_5
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 92
    :goto_2
    instance-of v1, p0, Ljava/lang/Number;

    if-nez v1, :cond_6

    return v2

    .line 93
    :cond_6
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    if-ltz p0, :cond_9

    if-eqz p1, :cond_7

    const/4 v0, 0x3

    :cond_7
    if-le p0, v0, :cond_8

    goto :goto_3

    .line 95
    :cond_8
    return p0

    .line 94
    :cond_9
    :goto_3
    return v2

    .line 96
    :catchall_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OEM_READ_FAILED dialogue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JMGO_COMFORT_OEM"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method

.method private static refresh(Ljava/lang/Object;Landroid/content/Context;Z)V
    .locals 5

    .line 199
    :try_start_0
    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->read(Landroid/content/Context;Z)I

    move-result v0

    .line 200
    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->available(Landroid/content/Context;Z)Z

    move-result p1

    const/4 p2, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    if-ltz v0, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, v1

    .line 201
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setChecked"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz p1, :cond_1

    if-lez v0, :cond_1

    goto :goto_1

    :cond_1
    move p2, v1

    .line 202
    :goto_1
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 201
    invoke-virtual {v2, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    instance-of p2, p0, Landroid/view/View;

    if-eqz p2, :cond_3

    check-cast p0, Landroid/view/View;

    if-eqz p1, :cond_2

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_2
    const p1, 0x3f0ccccd    # 0.55f

    :goto_2
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 204
    :cond_3
    goto :goto_3

    :catchall_0
    move-exception p0

    const-string p1, "JMGO_COMFORT_OEM"

    const-string p2, "TOGGLE_REFRESH_FAILED"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 205
    :goto_3
    return-void
.end method

.method private static speakerOnly(Landroid/content/Context;)Z
    .locals 7

    .line 41
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 42
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v1

    if-nez v1, :cond_5

    .line 43
    invoke-virtual {p0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    .line 44
    :cond_0
    nop

    .line 46
    const/4 v1, 0x2

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    array-length v2, p0

    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v5, p0, v3

    .line 47
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    if-ne v5, v1, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    .line 49
    :cond_1
    const/16 v6, 0x9

    if-eq v5, v6, :cond_3

    const/16 v6, 0xa

    if-eq v5, v6, :cond_3

    const/16 v6, 0x1d

    if-eq v5, v6, :cond_3

    const/16 v6, 0xb

    if-eq v5, v6, :cond_3

    const/16 v6, 0x16

    if-eq v5, v6, :cond_3

    const/16 v6, 0xc

    if-eq v5, v6, :cond_3

    const/16 v6, 0x8

    if-eq v5, v6, :cond_3

    const/4 v6, 0x7

    if-eq v5, v6, :cond_3

    const/4 v6, 0x3

    if-eq v5, v6, :cond_3

    const/4 v6, 0x4

    if-ne v5, v6, :cond_2

    goto :goto_2

    .line 46
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 58
    :cond_3
    :goto_2
    return v0

    .line 60
    :cond_4
    nop

    .line 61
    return v4

    .line 60
    :catchall_0
    move-exception p0

    const-string v1, "JMGO_COMFORT_OEM"

    const-string v2, "AUDIO_ROUTE_QUERY_FAILED"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0

    .line 43
    :cond_5
    :goto_3
    return v0
.end method

.method private static write(Landroid/content/Context;ZI)Z
    .locals 5

    .line 99
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_8

    invoke-static {v0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v2

    if-nez v2, :cond_8

    .line 100
    if-nez p2, :cond_5

    .line 101
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setPresenceEnabled(Landroid/content/Context;Z)Z

    move-result p1

    .line 102
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->isSpeechEnabled(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 103
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->setSpeechEnabled(Landroid/content/Context;Z)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move p2, v1

    goto :goto_1

    :cond_1
    :goto_0
    move p2, v0

    .line 104
    :goto_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 105
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setSpeechEnabled(Landroid/content/Context;Z)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    move p0, v1

    goto :goto_3

    :cond_3
    :goto_2
    move p0, v0

    .line 106
    :goto_3
    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    if-eqz p0, :cond_4

    goto :goto_4

    :cond_4
    move v0, v1

    :goto_4
    return v0

    .line 111
    :cond_5
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->isSpeechEnabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 112
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->setSpeechEnabled(Landroid/content/Context;Z)Z

    move-result p1

    if-nez p1, :cond_6

    return v1

    .line 113
    :cond_6
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->speechEnabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 114
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setSpeechEnabled(Landroid/content/Context;Z)Z

    move-result p1

    if-nez p1, :cond_7

    return v1

    .line 115
    :cond_7
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setPresenceEnabled(Landroid/content/Context;Z)Z

    move-result p0

    return p0

    .line 117
    :cond_8
    if-nez p1, :cond_14

    invoke-static {v1}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->advertised(Z)Z

    move-result v2

    if-nez v2, :cond_14

    .line 118
    if-nez p2, :cond_e

    .line 119
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->setEnabled(Landroid/content/Context;Z)Z

    move-result p1

    .line 120
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->isNightEnabled(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 121
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->setNightEnabled(Landroid/content/Context;Z)Z

    move-result p2

    if-eqz p2, :cond_9

    goto :goto_5

    :cond_9
    move p2, v1

    goto :goto_6

    :cond_a
    :goto_5
    move p2, v0

    .line 122
    :goto_6
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->enabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 123
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setEnabled(Landroid/content/Context;Z)Z

    move-result p0

    if-eqz p0, :cond_b

    goto :goto_7

    :cond_b
    move p0, v1

    goto :goto_8

    :cond_c
    :goto_7
    move p0, v0

    .line 124
    :goto_8
    if-eqz p1, :cond_d

    if-eqz p2, :cond_d

    if-eqz p0, :cond_d

    goto :goto_9

    :cond_d
    move v0, v1

    :goto_9
    return v0

    .line 129
    :cond_e
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->available(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 130
    invoke-static {p0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->isNightEnabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 131
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->setNightEnabled(Landroid/content/Context;Z)Z

    move-result p1

    if-nez p1, :cond_f

    return v1

    .line 132
    :cond_f
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->enabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 133
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setEnabled(Landroid/content/Context;Z)Z

    move-result p1

    if-nez p1, :cond_10

    return v1

    .line 134
    :cond_10
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OemNativeAvcBridge;->setEnabled(Landroid/content/Context;Z)Z

    move-result p0

    return p0

    .line 138
    :cond_11
    invoke-static {}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->getLastStatus()Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    move-result-object p1

    iget-boolean p1, p1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    if-eqz p1, :cond_13

    .line 139
    invoke-static {}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->getLastStatus()Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    move-result-object p1

    iget-boolean p1, p1, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->drcSupported:Z

    if-eqz p1, :cond_13

    .line 140
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->enabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 141
    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setEnabled(Landroid/content/Context;Z)Z

    move-result p1

    if-nez p1, :cond_12

    return v1

    .line 142
    :cond_12
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->setNightEnabled(Landroid/content/Context;Z)Z

    move-result p0

    return p0

    .line 144
    :cond_13
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/NightDynamicsAudio;->setEnabled(Landroid/content/Context;Z)Z

    move-result p0

    return p0

    .line 147
    :cond_14
    :try_start_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OemComfortAudioBridge;->api(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    .line 148
    if-eqz p1, :cond_15

    .line 149
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "setId"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    goto :goto_a

    .line 150
    :cond_15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "setDrcDts"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 151
    :goto_a
    if-eqz p1, :cond_16

    .line 152
    const/16 v2, 0x42

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v2, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_b

    .line 153
    :cond_16
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 154
    :goto_b
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 155
    :catchall_0
    move-exception p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OEM_WRITE_FAILED dialogue="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "JMGO_COMFORT_OEM"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method
