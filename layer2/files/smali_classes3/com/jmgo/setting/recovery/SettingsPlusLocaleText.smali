.class public final Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;
.super Ljava/lang/Object;
.source "SettingsPlusLocaleText.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static eventForLanguage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 206
    if-eqz p0, :cond_2

    const-string v0, "ru"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 207
    :cond_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->forLanguage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 208
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object p1

    .line 209
    :cond_1
    const-string p1, "\u0412\u041d\u0418\u041c\u0410\u041d\u0418\u0415: "

    const-string v0, "WARNING: "

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\u041d\u043e\u0440\u043c\u0430: "

    const-string v0, "Normal: "

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\u041b\u0430\u0437\u0435\u0440\u044b "

    const-string v0, "Lasers "

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\u00b0 \u00b7 \u043f\u043e\u0440\u043e\u0433 "

    const-string v0, "\u00b0 \u00b7 threshold "

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "CPU: \u0442\u0440\u043e\u0442\u0442\u043b\u0438\u043d\u0433"

    const-string v0, "CPU: throttling"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\u0422\u0435\u0441\u0442\u043e\u0432\u043e\u0435 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0435: \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442"

    const-string v0, "Test notification: diagnostics working"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 206
    :cond_2
    :goto_0
    return-object p0
.end method

.method public static eventText(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 204
    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->locale()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->eventForLanguage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static forLanguage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 15
    if-eqz p0, :cond_2

    const-string v0, "ru"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_2

    .line 16
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    :cond_1
    goto/16 :goto_0

    :sswitch_0
    const-string p1, "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u043e\u0432\u0435\u0440\u043d\u044b\u0445 \u0441\u0432\u0435\u0436\u0438\u0445 \u0434\u0430\u043d\u043d\u044b\u0445 \u043e\u0442 \u0432\u0441\u0435\u0445 \u043e\u0441\u043d\u043e\u0432\u043d\u044b\u0445 \u0434\u0430\u0442\u0447\u0438\u043a\u043e\u0432"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x74

    goto/16 :goto_1

    :sswitch_1
    const-string p1, "\u041f\u0440\u043e\u0446\u0435\u0441\u0441\u043e\u0440 \u00b7 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 / \u0447\u0430\u0441\u0442\u043e\u0442\u0430, %"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xe

    goto/16 :goto_1

    :sswitch_2
    const-string p1, "\u041f\u0435\u0440\u0435\u043c\u0435\u0449\u0435\u043d\u0438\u0435 \u043e\u0442\u043c\u0435\u043d\u0435\u043d\u043e"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x97

    goto/16 :goto_1

    :sswitch_3
    const-string p1, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x7c

    goto/16 :goto_1

    :sswitch_4
    const-string p1, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0432\u0435\u043d\u0442\u0438\u043b\u044f\u0442\u043e\u0440\u0430 \u043f\u0440\u0438 \u043f\u043e\u0434\u0430\u043d\u043d\u043e\u0439 \u043c\u043e\u0449\u043d\u043e\u0441\u0442\u0438"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x6f

    goto/16 :goto_1

    :sswitch_5
    const-string p1, "\u0414\u0430\u0442\u0447\u0438\u043a\u0438 \u043b\u0430\u0437\u0435\u0440\u043e\u0432: \u2014"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x5d

    goto/16 :goto_1

    :sswitch_6
    const-string p1, "  \u00b7  \u0414\u0438\u0430\u0444\u0440\u0430\u0433\u043c\u0430 "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8a

    goto/16 :goto_1

    :sswitch_7
    const-string p1, "\u041f\u0440\u043e\u0448\u0438\u0432\u043a\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x25

    goto/16 :goto_1

    :sswitch_8
    const-string p1, "\u0410\u0432\u0442\u043e\u0444\u043e\u043a\u0443\u0441 \u043f\u0440\u0438 \u043f\u0435\u0440\u0435\u043c\u0435\u0449"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x7d

    goto/16 :goto_1

    :sswitch_9
    const-string p1, "\u0412\u043d\u0438\u043c\u0430\u043d\u0438\u0435: \u0442\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430 \u0438\u043b\u0438 \u0442\u0440\u043e\u0442\u0442\u043b\u0438\u043d\u0433"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x21

    goto/16 :goto_1

    :sswitch_a
    const-string p1, "\u0421\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x52

    goto/16 :goto_1

    :sswitch_b
    const-string p1, "7 \u0434\u043d\u0435\u0439"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto/16 :goto_1

    :sswitch_c
    const-string p1, "\u043e\u0442\u043a\u043b\u044e\u0447\u0451\u043d"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x55

    goto/16 :goto_1

    :sswitch_d
    const-string p1, "\u0427\u0430\u0441\u0442\u043e\u0442\u0430 "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x58

    goto/16 :goto_1

    :sswitch_e
    const-string p1, "CPU \u00b7 \u043d\u0430\u0433\u0440\u0435\u0432 / \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x4b

    goto/16 :goto_1

    :sswitch_f
    const-string p1, "\u0422\u0435\u0441\u0442 \u0437\u0430\u043f\u0438\u0441\u0430\u043d \u00b7 \u0441\u043c. \u00ab\u0416\u0443\u0440\u043d\u0430\u043b\u00bb"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x1f

    goto/16 :goto_1

    :sswitch_10
    const-string p1, "CPU \u00b7 \u0432\u044b\u0441\u043e\u043a\u0430\u044f \u0442\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x35

    goto/16 :goto_1

    :sswitch_11
    const-string p1, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c \u043b\u0430\u0437\u0435\u0440\u043e\u0432"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x49

    goto/16 :goto_1

    :sswitch_12
    const-string p1, " \u0413\u0411 \u0432\u0441\u0435\u0433\u043e"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x2b

    goto/16 :goto_1

    :sswitch_13
    const-string p1, "\u0412\u0435\u043d\u0442\u0438\u043b\u044f\u0442\u043e\u0440\u044b \u00b7 \u043e\u0431/\u043c\u0438\u043d \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x17

    goto/16 :goto_1

    :sswitch_14
    const-string p1, "\u041c\u0413\u0446 / \u0437\u0430\u043d\u044f\u0442\u043e \u041e\u0417\u0423"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x64

    goto/16 :goto_1

    :sswitch_15
    const-string p1, "\u0423\u0431\u0440\u0430\u0442\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x82

    goto/16 :goto_1

    :sswitch_16
    const-string p1, "\u0421\u0442\u0430\u0442\u0443\u0441"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x6b

    goto/16 :goto_1

    :sswitch_17
    const-string p1, "\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u044b \u00b7 \u043e\u0445\u043b\u0430\u0436\u0434\u0435\u043d\u0438\u0435 \u00b7 \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x7

    goto/16 :goto_1

    :sswitch_18
    const-string p1, "\u041f\u043e\u0440\u043e\u0433 "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x59

    goto/16 :goto_1

    :sswitch_19
    const-string p1, "\u041f\u0430\u043d\u0435\u043b\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x7a

    goto/16 :goto_1

    :sswitch_1a
    const-string p1, "\u041f\u0430\u043c\u044f\u0442\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x2a

    goto/16 :goto_1

    :sswitch_1b
    const-string p1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x83

    goto/16 :goto_1

    :sswitch_1c
    const-string p1, "\u041d\u0435\u0434\u043e\u0441\u0442\u0430\u0442\u043e\u0447\u043d\u043e \u0434\u0430\u043d\u043d\u044b\u0445 \u0434\u0430\u0442\u0447\u0438\u043a\u043e\u0432"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x22

    goto/16 :goto_1

    :sswitch_1d
    const-string p1, "\u041c\u043e\u0449\u043d. "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x5f

    goto/16 :goto_1

    :sswitch_1e
    const-string p1, "\u041c\u043e\u0434\u0435\u043b\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x24

    goto/16 :goto_1

    :sswitch_1f
    const-string p1, "\u041d\u0435\u0442 \u043d\u043e\u0432\u044b\u0445 \u0438\u0437\u043c\u0435\u0440\u0435\u043d\u0438\u0439"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x20

    goto/16 :goto_1

    :sswitch_20
    const-string p1, " \u00b7 \u0412\u044b\u043a\u043b."

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa6

    goto/16 :goto_1

    :sswitch_21
    const-string p1, "\u041b\u0430\u0437\u0435\u0440\u044b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x3b

    goto/16 :goto_1

    :sswitch_22
    const-string p1, "\u0417\u0434\u0435\u0441\u044c \u043d\u0435\u0434\u043e\u0441\u0442\u0430\u0442\u043e\u0447\u043d\u043e \u043c\u0435\u0441\u0442\u0430 \u0434\u043b\u044f \u043f\u0435\u0440\u0435\u043c\u0435\u0449\u0435\u043d\u0438\u044f"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x7b

    goto/16 :goto_1

    :sswitch_23
    const-string p1, "\u0412\u044b\u0431\u0435\u0440\u0438 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e \u0438\u043b\u0438 \u0434\u0440\u0443\u0433\u0443\u044e \u043a\u043d\u043e\u043f\u043a\u0443. \u041f\u043e\u043a\u0430\u0437\u0430\u0442\u0435\u043b\u044c \u0437\u0430\u043d\u0438\u043c\u0430\u0435\u0442 \u0446\u0435\u043b\u0443\u044e \u044f\u0447\u0435\u0439\u043a\u0443."

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x95

    goto/16 :goto_1

    :sswitch_24
    const-string p1, "\u041c\u0430\u043a\u0441."

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x61

    goto/16 :goto_1

    :sswitch_25
    const-string p1, "\u0412\u044b\u0445\u043e\u0434"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x2e

    goto/16 :goto_1

    :sswitch_26
    const-string p1, "\u0412\u0445\u043e\u0434\u044b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x92

    goto/16 :goto_1

    :sswitch_27
    const-string p1, "\u0426\u041f\u0423 / \u041e\u0417\u0423"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x4a

    goto/16 :goto_1

    :sswitch_28
    const-string p1, "\u041f\u0435\u0440\u0435\u043c\u0435\u0449\u0435\u043d\u0438\u0435: \u0441\u0442\u0440\u0435\u043b\u043a\u0430\u043c\u0438 \u0432\u044b\u0431\u0435\u0440\u0438 \u043c\u0435\u0441\u0442\u043e, OK \u2014 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u044c, \u041d\u0430\u0437\u0430\u0434 \u2014 \u043e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xac

    goto/16 :goto_1

    :sswitch_29
    const-string p1, "\u0414\u043b\u044f \u044d\u0442\u043e\u0439 \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0438 \u043d\u0435\u0442 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u044b\u0445 \u0441\u043e\u0441\u0435\u0434\u043d\u0438\u0445 \u044f\u0447\u0435\u0435\u043a"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x7f

    goto/16 :goto_1

    :sswitch_2a
    const-string p1, "\u0416\u0443\u0440\u043d\u0430\u043b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x6

    goto/16 :goto_1

    :sswitch_2b
    const-string p1, "\u0421\u0442\u0440\u0435\u043b\u043a\u0438 \u2014 \u043f\u043e\u0437\u0438\u0446\u0438\u044f \u00b7 OK \u2014 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u00b7 \u041d\u0430\u0437\u0430\u0434 \u2014 \u043e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x87

    goto/16 :goto_1

    :sswitch_2c
    const-string p1, "\u0411\u043b\u043e\u043a \u0410 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa7

    goto/16 :goto_1

    :sswitch_2d
    const-string p1, "\u041c\u0430\u0442\u0440\u0438\u0446\u0430 / \u043e\u0431\u044a\u0435\u043a\u0442\u0438\u0432"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x4c

    goto/16 :goto_1

    :sswitch_2e
    const-string p1, "\u0421\u0435\u0430\u043d\u0441 \u00b7 \u2014"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x6c

    goto/16 :goto_1

    :sswitch_2f
    const-string p1, "\u0411\u043b\u043e\u043a \u0411"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xaa

    goto/16 :goto_1

    :sswitch_30
    const-string p1, "\u0411\u043b\u043e\u043a \u0410"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa9

    goto/16 :goto_1

    :sswitch_31
    const-string p1, "\u0411\u041b\u041e\u041a \u0411"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xae

    goto/16 :goto_1

    :sswitch_32
    const-string p1, "\u0411\u041b\u041e\u041a \u0410"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xad

    goto/16 :goto_1

    :sswitch_33
    const-string p1, "CPU: \u0442\u0440\u043e\u0442\u0442\u043b\u0438\u043d\u0433"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x46

    goto/16 :goto_1

    :sswitch_34
    const-string p1, "\u041b\u0430\u0437\u0435\u0440\u044b \u00b7 \u0434\u043e \u0441\u043d\u0438\u0436\u0435\u043d\u0438\u044f \u044f\u0440\u043a\u043e\u0441\u0442\u0438"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x37

    goto/16 :goto_1

    :sswitch_35
    const-string p1, "\u25cb \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u044b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x1c

    goto/16 :goto_1

    :sswitch_36
    const-string p1, "\u041f\u0440\u043e\u0446\u0435\u0441\u0441\u043e\u0440 \u00b7 % \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x18

    goto/16 :goto_1

    :sswitch_37
    const-string p1, "ADB 5558 \u0432\u043a\u043b\u044e\u0447\u0451\u043d. \u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u0442\u0435\u0441\u044c \u0441 \u041f\u041a."

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb2

    goto/16 :goto_1

    :sswitch_38
    const-string p1, "DMD, \u043b\u0430\u0437\u0435\u0440\u044b \u0438 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u043e\u0440 \u0432 \u0434\u043e\u043f\u0443\u0441\u0442\u0438\u043c\u043e\u043c \u0434\u0438\u0430\u043f\u0430\u0437\u043e\u043d\u0435"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x73

    goto/16 :goto_1

    :sswitch_39
    const-string p1, "\u0427\u0430\u0441\u0442\u043e\u0442\u0430 CPU"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x28

    goto/16 :goto_1

    :sswitch_3a
    const-string p1, "\u0423\u0431\u0440\u0430\u0442\u044c \u0438\u0437 \u0431\u043b\u043e\u043a\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xab

    goto/16 :goto_1

    :sswitch_3b
    const-string p1, "\u0412\u0435\u043d\u0442\u0438\u043b\u044f\u0442\u043e\u0440\u044b \u00b7 \u043e\u0431/\u043c\u0438\u043d"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xd

    goto/16 :goto_1

    :sswitch_3c
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c Wi-Fi"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x4f

    goto/16 :goto_1

    :sswitch_3d
    const-string p1, "\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u044b \u00b7 \u00b0C \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x16

    goto/16 :goto_1

    :sswitch_3e
    const-string p1, "\u0420\u0443\u0447\u043d\u0430\u044f \u0442\u0440\u0430\u043f\u0435\u0446\u0438\u044f"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x94

    goto/16 :goto_1

    :sswitch_3f
    const-string p1, "\u0412\u0435\u043d\u0442\u0438\u043b\u044f\u0442\u043e\u0440\u044b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8d

    goto/16 :goto_1

    :sswitch_40
    const-string p1, "\u0417\u0430\u043f\u0438\u0441\u0430\u0442\u044c \u0442\u0435\u0441\u0442\u043e\u0432\u043e\u0435 \u0441\u043e\u0431\u044b\u0442\u0438\u0435"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x39

    goto/16 :goto_1

    :sswitch_41
    const-string p1, "\u0420\u0443\u0447\u043d\u043e\u0439 \u0444\u043e\u043a\u0443\u0441"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x93

    goto/16 :goto_1

    :sswitch_42
    const-string p1, "\u041f\u0430\u043c\u044f\u0442\u044c: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x65

    goto/16 :goto_1

    :sswitch_43
    const-string p1, "\u041c\u0430\u043a\u0441\u0438\u043c\u0430\u043b\u044c\u043d\u044b\u0435 \u043f\u043e\u043a\u0430\u0437\u0430\u0442\u0435\u043b\u0438 \u0437\u0430 \u0441\u0435\u0430\u043d\u0441"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x51

    goto/16 :goto_1

    :sswitch_44
    const-string p1, "\u041f\u043e\u043b\u043d\u044b\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa2

    goto/16 :goto_1

    :sswitch_45
    const-string p1, "\u0421\u043e\u0431\u044b\u0442\u0438\u0439 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x11

    goto/16 :goto_1

    :sswitch_46
    const-string p1, "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8e

    goto/16 :goto_1

    :sswitch_47
    const-string p1, "\u25cf  \u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e    "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x19

    goto/16 :goto_1

    :sswitch_48
    const-string p1, "\u0411\u043b\u043e\u043a \u0411 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa8

    goto/16 :goto_1

    :sswitch_49
    const-string p1, "\u041d\u043e\u0440\u043c\u0430: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x42

    goto/16 :goto_1

    :sswitch_4a
    const-string p1, "\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0451\u043d"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x54

    goto/16 :goto_1

    :sswitch_4b
    const-string p1, "\u041e\u0436\u0438\u0434\u0430\u043d\u0438\u0435 \u0434\u0430\u043d\u043d\u044b\u0445"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x32

    goto/16 :goto_1

    :sswitch_4c
    const-string p1, "\u0413\u0440\u0430\u0444\u0438\u043a\u0438"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x5

    goto/16 :goto_1

    :sswitch_4d
    const-string p1, "\u041f\u0440\u043e\u0446\u0435\u0441\u0441\u043e\u0440 \u0431\u043b\u0438\u0437\u043a\u043e \u043a \u043f\u043e\u0440\u043e\u0433\u0443 \u043f\u0435\u0440\u0435\u0433\u0440\u0435\u0432\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x72

    goto/16 :goto_1

    :sswitch_4e
    const-string p1, "\u0410\u044d\u0440\u043e\u043c\u044b\u0448\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x9f

    goto/16 :goto_1

    :sswitch_4f
    const-string p1, "1 \u0447\u0430\u0441"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    goto/16 :goto_1

    :sswitch_50
    const-string p1, " \u043c\u0438\u043d"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x79

    goto/16 :goto_1

    :sswitch_51
    const-string p1, " \u041c\u0413\u0446"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x27

    goto/16 :goto_1

    :sswitch_52
    const-string p1, "\u043d\u0435\u0434"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x76

    goto/16 :goto_1

    :sswitch_53
    const-string p1, "\u043c\u0435\u0441"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x75

    goto/16 :goto_1

    :sswitch_54
    const-string p1, "\u0427\u0438\u043f"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x26

    goto/16 :goto_1

    :sswitch_55
    const-string p1, "\u041d/\u0414"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x69

    goto/16 :goto_1

    :sswitch_56
    const-string p1, " \u041c\u0411"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x66

    goto/16 :goto_1

    :sswitch_57
    const-string p1, " \u0413\u0446"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x2d

    goto/16 :goto_1

    :sswitch_58
    const-string p1, "\u041e\u041a"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x68

    goto/16 :goto_1

    :sswitch_59
    const-string p1, "\u043c "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x14

    goto/16 :goto_1

    :sswitch_5a
    const-string p1, "\u04122"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x3d

    goto/16 :goto_1

    :sswitch_5b
    const-string p1, "\u04121"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x3c

    goto/16 :goto_1

    :sswitch_5c
    const-string p1, "\u0447"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x78

    goto/16 :goto_1

    :sswitch_5d
    const-string p1, "\u0441"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x15

    goto/16 :goto_1

    :sswitch_5e
    const-string p1, "\u0434"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x77

    goto/16 :goto_1

    :sswitch_5f
    const-string p1, "\u0412\u041d\u0418\u041c\u0410\u041d\u0418\u0415: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x41

    goto/16 :goto_1

    :sswitch_60
    const-string p1, "\u041b\u0430\u0437\u0435\u0440\u044b \u0431\u043b\u0438\u0437\u043a\u043e \u043a \u0441\u043d\u0438\u0436\u0435\u043d\u0438\u044e \u044f\u0440\u043a\u043e\u0441\u0442\u0438"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x71

    goto/16 :goto_1

    :sswitch_61
    const-string p1, "\u0414\u0438\u0430\u0444\u0440\u0430\u0433\u043c\u0430 \u2212"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x9b

    goto/16 :goto_1

    :sswitch_62
    const-string p1, "\u0414\u0438\u0430\u0444\u0440\u0430\u0433\u043c\u0430 +"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x9a

    goto/16 :goto_1

    :sswitch_63
    const-string p1, " \u041c\u0411 \u0432\u0441\u0435\u0433\u043e"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x29

    goto/16 :goto_1

    :sswitch_64
    const-string p1, "\u0422\u0435\u0441\u0442\u043e\u0432\u043e\u0435 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u0435: \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x47

    goto/16 :goto_1

    :sswitch_65
    const-string p1, "   (OK \u2014 \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c)"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb

    goto/16 :goto_1

    :sswitch_66
    const-string p1, "\u0426\u041f\u0423 / \u043d\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8b

    goto/16 :goto_1

    :sswitch_67
    const-string p1, "\u0420\u0430\u0441\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x96

    goto/16 :goto_1

    :sswitch_68
    const-string p1, "\u0410\u0440\u0445\u0438\u0432 7 \u0441\u0443\u0442\u043e\u043a \u00b7 \u043a\u0440\u0430\u0441\u043d\u044b\u0435 \u043c\u0435\u0442\u043a\u0438: \u0442\u0440\u043e\u0442\u0442\u043b\u0438\u043d\u0433 CPU"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xf

    goto/16 :goto_1

    :sswitch_69
    const-string p1, "\u041e\u0434\u0438\u043d \u0441\u0431\u043e\u0440\u0449\u0438\u043a JMGO \u00b7 \u0431\u0435\u0437 \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f \u043e\u0445\u043b\u0430\u0436\u0434\u0435\u043d\u0438\u044f"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x9

    goto/16 :goto_1

    :sswitch_6a
    const-string p1, "\u041d\u0435\u0434\u0430\u0432\u043d\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa0

    goto/16 :goto_1

    :sswitch_6b
    const-string p1, "ADB 5558 \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb4

    goto/16 :goto_1

    :sswitch_6c
    const-string p1, "\u0414\u043e \u0441\u043d\u0438\u0436\u0435\u043d\u0438\u044f: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x5c

    goto/16 :goto_1

    :sswitch_6d
    const-string p1, "\u041f\u0418\u041a\u0418 \u0417\u0410 \u0421\u0415\u0410\u041d\u0421"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x6a

    goto/16 :goto_1

    :sswitch_6e
    const-string p1, "\u041f\u0435\u0440\u0435\u043c\u0435\u0441\u0442\u0438\u0442\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x85

    goto/16 :goto_1

    :sswitch_6f
    const-string p1, "\u0421\u043e\u0431\u044b\u0442\u0438\u0439 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442. \u041d\u043e\u0432\u044b\u0435 \u0437\u0430\u043f\u0438\u0441\u0438 \u043f\u043e\u044f\u0432\u043b\u044f\u044e\u0442\u0441\u044f \u0432\u043e \u0432\u0440\u0435\u043c\u044f \u043c\u043e\u043d\u0438\u0442\u043e\u0440\u0438\u043d\u0433\u0430."

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x43

    goto/16 :goto_1

    :sswitch_70
    const-string p1, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u0437\u0430 \u0441\u0435\u0430\u043d\u0441"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x81

    goto/16 :goto_1

    :sswitch_71
    const-string p1, "\u0411\u044b\u0441\u0442\u0440\u044b\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa3

    goto/16 :goto_1

    :sswitch_72
    const-string p1, "\u041f\u0435\u0440\u0435\u0434\u0430\u0447\u0430 \u0441 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa1

    goto/16 :goto_1

    :sswitch_73
    const-string p1, "\u0414\u0430\u0442\u0447\u0438\u043a\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x30

    goto/16 :goto_1

    :sswitch_74
    const-string p1, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u0438\u0441\u0442\u043e\u0440\u0438\u044e: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa

    goto/16 :goto_1

    :sswitch_75
    const-string p1, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f: \u043e\u0431\u044f\u0437\u0430\u0442\u0435\u043b\u044c\u043d\u044b\u0439 \u0430\u0440\u0445\u0438\u0432 7 \u0441\u0443\u0442\u043e\u043a \u00b7 5 \u0441 \u0432 \u0444\u043e\u043d\u0435"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x3a

    goto/16 :goto_1

    :sswitch_76
    const-string p1, "\u0414\u0438\u0430\u0444\u0440\u0430\u0433\u043c\u0430 "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x63

    goto/16 :goto_1

    :sswitch_77
    const-string p1, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb5

    goto/16 :goto_1

    :sswitch_78
    const-string p1, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x89

    goto/16 :goto_1

    :sswitch_79
    const-string p1, "DMD / \u043e\u0431\u044a\u0435\u043a\u0442\u0438\u0432, \u00b0C"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x5a

    goto/16 :goto_1

    :sswitch_7a
    const-string p1, "\u0410\u0432\u0442\u043e\u0444\u043e\u043a\u0443\u0441"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x90

    goto/16 :goto_1

    :sswitch_7b
    const-string p1, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x4

    goto/16 :goto_1

    :sswitch_7c
    const-string p1, "\u0421\u0438\u0433\u043d\u0430\u043b\u044b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x3

    goto/16 :goto_1

    :sswitch_7d
    const-string p1, " \u00b7 \u0412\u043a\u043b."

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa5

    goto/16 :goto_1

    :sswitch_7e
    const-string p1, "\u0421\u0435\u0430\u043d\u0441 \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x56

    goto/16 :goto_1

    :sswitch_7f
    const-string p1, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0434\u043e\u0441\u0442\u0443\u043f \u043a ADB \u043d\u0430 \u043f\u043e\u0441\u0442\u043e\u044f\u043d\u043d\u043e\u043c \u043f\u043e\u0440\u0442\u0443 5558 \u043f\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0439 \u0441\u0435\u0442\u0438?\n\n\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u043f\u0435\u0440\u0435\u043d\u0430\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u0442\u0441\u044f \u043d\u0430 \u0448\u0442\u0430\u0442\u043d\u044b\u0439 \u0437\u0430\u0449\u0438\u0449\u0451\u043d\u043d\u044b\u0439 \u043f\u043e\u0440\u0442 ADB TLS. \u041a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440 \u0434\u043e\u043b\u0436\u0435\u043d \u0431\u044b\u0442\u044c \u0441\u043f\u0430\u0440\u0435\u043d \u0441 \u043f\u0440\u043e\u0435\u043a\u0442\u043e\u0440\u043e\u043c. \u041d\u0435 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 5558 \u0432 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u0443\u0439\u0442\u0435 \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043e\u0432\u0435\u0440\u0435\u043d\u043d\u0443\u044e \u0441\u0435\u0442\u044c.\n\n\u0412\u043a\u043b\u044e\u0447\u0451\u043d\u043d\u043e\u0435 \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0431\u0443\u0434\u0435\u0442 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043f\u0440\u043e\u0435\u043a\u0442\u043e\u0440\u0430."

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb7

    goto/16 :goto_1

    :sswitch_80
    const-string p1, "\u0421\u043e\u0431\u044b\u0442\u0438\u044f Settings+ \u0438 \u0432\u0435\u0440\u0441\u0438\u044f \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 \u00b7 \u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 14 \u0434\u043d\u0435\u0439"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb1

    goto/16 :goto_1

    :sswitch_81
    const-string p1, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c \u2212"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x99

    goto/16 :goto_1

    :sswitch_82
    const-string p1, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c +"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x98

    goto/16 :goto_1

    :sswitch_83
    const-string p1, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u0438\u0437\u043c\u0435\u0440\u0435\u043d\u0438\u0439 \u043f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x40

    goto/16 :goto_1

    :sswitch_84
    const-string p1, "DMD \u0431\u043b\u0438\u0437\u043a\u043e \u043a \u043f\u043e\u0440\u043e\u0433\u0443 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x70

    goto/16 :goto_1

    :sswitch_85
    const-string p1, "   \u0411\u0430\u043d\u043d\u0435\u0440\u044b \u043f\u043e\u0432\u0435\u0440\u0445 \u0432\u0438\u0434\u0435\u043e"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x1d

    goto/16 :goto_1

    :sswitch_86
    const-string p1, "\u00b0 \u00b7 \u043f\u043e\u0440\u043e\u0433 "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x45

    goto/16 :goto_1

    :sswitch_87
    const-string p1, "\u0417\u0430\u043c\u0435\u043d\u0438\u0442\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x84

    goto/16 :goto_1

    :sswitch_88
    const-string p1, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8f

    goto/16 :goto_1

    :sswitch_89
    const-string p1, "\u041e\u0436\u0438\u0434\u0430\u043d\u0438\u0435 \u0434\u0430\u043d\u043d\u044b\u0445\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x6d

    goto/16 :goto_1

    :sswitch_8a
    const-string p1, "\u0422\u043e\u043a RGB: \u2014"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x62

    goto/16 :goto_1

    :sswitch_8b
    const-string p1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x3e

    goto/16 :goto_1

    :sswitch_8c
    const-string p1, "\u041a\u0430\u043a\u0438\u0435 \u0441\u043e\u0431\u044b\u0442\u0438\u044f \u0437\u0430\u043f\u0438\u0441\u044b\u0432\u0430\u0442\u044c \u0438 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x34

    goto/16 :goto_1

    :sswitch_8d
    const-string p1, "\u0416\u0443\u0440\u043d\u0430\u043b: \u0434\u043e 100 \u0441\u043e\u0431\u044b\u0442\u0438\u0439, \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u0435\u0442\u0441\u044f \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e \u00b7 \u0437\u0430\u043f\u0438\u0441\u044c \u043f\u0440\u0438 \u043c\u043e\u043d\u0438\u0442\u043e\u0440\u0438\u043d\u0433\u0435"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x12

    goto/16 :goto_1

    :sswitch_8e
    const-string p1, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043a\u043e\u043d\u043a\u0440\u0435\u0442\u043d\u0443\u044e \u0448\u0442\u0430\u0442\u043d\u0443\u044e \u043a\u043d\u043e\u043f\u043a\u0443 \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u041a\u041d\u041e\u041f\u041a\u0418 JMGO"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x86

    goto/16 :goto_1

    :sswitch_8f
    const-string p1, "\u041f\u0440\u043e\u0435\u043a\u0442\u043e\u0440  \u00b7  \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x31

    goto/16 :goto_1

    :sswitch_90
    const-string p1, "\u0421\u043e\u0431\u044b\u0442\u0438\u044f  \u00b7  \u043f\u0440\u0435\u0434\u0443\u043f\u0440\u0435\u0436\u0434\u0435\u043d\u0438\u0435 \u0438 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x10

    goto/16 :goto_1

    :sswitch_91
    const-string p1, " \u00b7 \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xa4

    goto/16 :goto_1

    :sswitch_92
    const-string p1, "DMD \u00b7 \u0434\u043e \u043f\u043e\u0440\u043e\u0433\u0430 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x38

    goto/16 :goto_1

    :sswitch_93
    const-string p1, "\u042d\u043b\u0435\u043c\u0435\u043d\u0442 \u0443\u0436\u0435 \u043d\u0430 \u043f\u0430\u043d\u0435\u043b\u0438 \u0438\u043b\u0438 \u043d\u0435\u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x80

    goto/16 :goto_1

    :sswitch_94
    const-string p1, "\u043d\u0435\u0442 \u0438\u0441\u0442\u043e\u0440\u0438\u0438"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x13

    goto/16 :goto_1

    :sswitch_95
    const-string p1, "\u0427\u0430\u0441\u0442\u043e\u0442\u0430 \u043e\u0442 \u043c\u0430\u043a\u0441."

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x3f

    goto/16 :goto_1

    :sswitch_96
    const-string p1, "\u0412\u0435\u043d\u0442\u0438\u043b\u044f\u0442\u043e\u0440\u044b, \u043e\u0431/\u043c\u0438\u043d"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x4e

    goto/16 :goto_1

    :sswitch_97
    const-string p1, "\u041f\u043e\u043a\u0430\u0437\u0430\u043d\u044b \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b\u0435 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0435 \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u044b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x33

    goto/16 :goto_1

    :sswitch_98
    const-string p1, "\u26a0 \u0422\u0440\u043e\u0442\u0442\u043b\u0438\u043d\u0433"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x57

    goto/16 :goto_1

    :sswitch_99
    const-string p1, "24 \u0447\u0430\u0441\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto/16 :goto_1

    :sswitch_9a
    const-string p1, "\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u044b \u00b7 \u00b0C"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xc

    goto/16 :goto_1

    :sswitch_9b
    const-string p1, "% \u00b7 \u0446\u0435\u043b\u044c "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x60

    goto/16 :goto_1

    :sswitch_9c
    const-string p1, "\u0421\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0435 \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u044b \u043f\u043e\u043a\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x2f

    goto/16 :goto_1

    :sswitch_9d
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u044c ADB 5558. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u0443\u044e \u043e\u0442\u043b\u0430\u0434\u043a\u0443."

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb3

    goto/16 :goto_1

    :sswitch_9e
    const-string p1, "\u0410\u0424 \u043f\u0440\u0438 \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u0438"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x7e

    goto/16 :goto_1

    :sswitch_9f
    const-string p1, "\u0414\u043b\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0441\u0435\u0430\u043d\u0441\u0430: \u2014"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x53

    goto/16 :goto_1

    :sswitch_a0
    const-string p1, "\u041b\u0430\u0437\u0435\u0440\u044b, \u00b0C"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x4d

    goto/16 :goto_1

    :sswitch_a1
    const-string p1, "\u0423\u043c\u043d\u0430\u044f \u044f\u0440\u043a\u043e\u0441\u0442\u044c \u2212"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x9d

    goto/16 :goto_1

    :sswitch_a2
    const-string p1, "\u0423\u043c\u043d\u0430\u044f \u044f\u0440\u043a\u043e\u0441\u0442\u044c +"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x9c

    goto/16 :goto_1

    :sswitch_a3
    const-string p1, "\u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0432\u0445\u043e\u0434"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x9e

    goto/16 :goto_1

    :sswitch_a4
    const-string p1, "\u041d\u0430\u043a\u043e\u043f\u0438\u0442\u0435\u043b\u044c"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x2c

    goto/16 :goto_1

    :sswitch_a5
    const-string p1, "\u0412\u041d\u0418\u041c\u0410\u041d\u0418\u0415"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x67

    goto/16 :goto_1

    :sswitch_a6
    const-string p1, "\u0414\u043e \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x5b

    goto/16 :goto_1

    :sswitch_a7
    const-string p1, "\u25cb  \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e    "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x1a

    goto/16 :goto_1

    :sswitch_a8
    const-string p1, "\u0412\u0435\u043d\u0442\u0438\u043b\u044f\u0442\u043e\u0440 1 / \u0412\u0435\u043d\u0442\u0438\u043b\u044f\u0442\u043e\u0440 2"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x5e

    goto/16 :goto_1

    :sswitch_a9
    const-string p1, "JMGO Temp \u00b7 \u0412\u041d\u0418\u041c\u0410\u041d\u0418\u0415\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x48

    goto/16 :goto_1

    :sswitch_aa
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c Bluetooth"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x50

    goto/16 :goto_1

    :sswitch_ab
    const-string p1, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u043e\u0442\u0447\u0451\u0442 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb0

    goto/16 :goto_1

    :sswitch_ac
    const-string p1, "\u0421\u0431\u043e\u0440\u0449\u0438\u043a \u043d\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u044f\u0435\u0442 \u043f\u043e\u043a\u0430\u0437\u0430\u043d\u0438\u044f"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x6e

    goto/16 :goto_1

    :sswitch_ad
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0435\u043d\u0438\u0435 ADB"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xb6

    goto/16 :goto_1

    :sswitch_ae
    const-string p1, "\u0422\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430 \u043b\u0430\u0437\u0435\u0440\u043e\u0432"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8c

    goto/16 :goto_1

    :sswitch_af
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0442\u0435\u043b\u0435\u043c\u0435\u0442\u0440\u0438\u044e"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x23

    goto :goto_1

    :sswitch_b0
    const-string p1, "ADB \u043f\u043e Wi-Fi \u00b7 5558"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0xaf

    goto :goto_1

    :sswitch_b1
    const-string p1, "\u041b\u0430\u0437\u0435\u0440\u044b "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x44

    goto :goto_1

    :sswitch_b2
    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0431\u0430\u043d\u043d\u0435\u0440\u0430: \u0442\u0435\u0441\u0442\u043e\u0432\u043e\u0435 \u0441\u043e\u0431\u044b\u0442\u0438\u0435"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x1e

    goto :goto_1

    :sswitch_b3
    const-string p1, "\u25cf \u0412\u043a\u043b\u044e\u0447\u0435\u043d\u044b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x1b

    goto :goto_1

    :sswitch_b4
    const-string p1, "\u0413\u0440\u043e\u043c\u043a\u043e\u0441\u0442\u044c "

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x88

    goto :goto_1

    :sswitch_b5
    const-string p1, "\u0410\u0432\u0442\u043e\u0442\u0440\u0430\u043f\u0435\u0446\u0438\u044f"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x91

    goto :goto_1

    :sswitch_b6
    const-string p1, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u043a \u0434\u0430\u0442\u0447\u0438\u043a\u0430\u043c\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x8

    goto :goto_1

    :sswitch_b7
    const-string p1, "\u0422\u0440\u043e\u0442\u0442\u043b\u0438\u043d\u0433 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u043e\u0440\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x36

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    const-string v0, "Status"

    packed-switch p1, :pswitch_data_0

    .line 201
    return-object p0

    .line 200
    :pswitch_0
    const-string p0, "Enable LAN access to ADB on port 5558?\n\nConnections are forwarded to the native secure ADB TLS port. Pair your computer with the projector first. Do not expose port 5558 to the internet; use only a trusted network.\n\nThe enabled state is restored after reboot."

    return-object p0

    .line 199
    :pswitch_1
    const-string p0, "Unable to open ADB confirmation"

    return-object p0

    .line 198
    :pswitch_2
    const-string p0, "Enable"

    return-object p0

    .line 197
    :pswitch_3
    const-string p0, "ADB 5558 disabled"

    return-object p0

    .line 196
    :pswitch_4
    const-string p0, "Unable to enable ADB 5558. Check system debugging."

    return-object p0

    .line 195
    :pswitch_5
    const-string p0, "ADB 5558 enabled. Connect from your PC."

    return-object p0

    .line 194
    :pswitch_6
    const-string p0, "Settings+ events and device version \u00b7 retained for 14 days"

    return-object p0

    .line 193
    :pswitch_7
    const-string p0, "Send report to developer"

    return-object p0

    .line 192
    :pswitch_8
    const-string p0, "ADB over Wi-Fi \u00b7 5558"

    return-object p0

    .line 191
    :pswitch_9
    const-string p0, "BLOCK B"

    return-object p0

    .line 190
    :pswitch_a
    const-string p0, "BLOCK A"

    return-object p0

    .line 189
    :pswitch_b
    const-string p0, "Move: arrows to select, OK to confirm, Back to cancel"

    return-object p0

    .line 188
    :pswitch_c
    const-string p0, "Remove from block"

    return-object p0

    .line 187
    :pswitch_d
    const-string p0, "Block B"

    return-object p0

    .line 186
    :pswitch_e
    const-string p0, "Block A"

    return-object p0

    .line 185
    :pswitch_f
    const-string p0, "Block B restored"

    return-object p0

    .line 184
    :pswitch_10
    const-string p0, "Block A restored"

    return-object p0

    .line 183
    :pswitch_11
    const-string p0, " \u00b7 Off"

    return-object p0

    .line 182
    :pswitch_12
    const-string p0, " \u00b7 On"

    return-object p0

    .line 181
    :pswitch_13
    const-string p0, " \u00b7 state unknown"

    return-object p0

    .line 180
    :pswitch_14
    const-string p0, "Quick settings"

    return-object p0

    .line 179
    :pswitch_15
    const-string p0, "Full settings"

    return-object p0

    .line 178
    :pswitch_16
    const-string p0, "Transfer from phone"

    return-object p0

    .line 177
    :pswitch_17
    const-string p0, "Recent apps"

    return-object p0

    .line 176
    :pswitch_18
    const-string p0, "Air mouse"

    return-object p0

    .line 175
    :pswitch_19
    const-string p0, "Next input"

    return-object p0

    .line 174
    :pswitch_1a
    const-string p0, "Smart brightness \u2212"

    return-object p0

    .line 173
    :pswitch_1b
    const-string p0, "Smart brightness +"

    return-object p0

    .line 172
    :pswitch_1c
    const-string p0, "Iris \u2212"

    return-object p0

    .line 171
    :pswitch_1d
    const-string p0, "Iris +"

    return-object p0

    .line 170
    :pswitch_1e
    const-string p0, "Brightness \u2212"

    return-object p0

    .line 169
    :pswitch_1f
    const-string p0, "Brightness +"

    return-object p0

    .line 168
    :pswitch_20
    const-string p0, "Move cancelled"

    return-object p0

    .line 167
    :pswitch_21
    const-string p0, "Layout saved"

    return-object p0

    .line 166
    :pswitch_22
    const-string p0, "Choose a free slot or another button. A metric occupies a full cell."

    return-object p0

    .line 165
    :pswitch_23
    const-string p0, "Manual keystone"

    return-object p0

    .line 164
    :pswitch_24
    const-string p0, "Manual focus"

    return-object p0

    .line 163
    :pswitch_25
    const-string p0, "Inputs"

    return-object p0

    .line 162
    :pswitch_26
    const-string p0, "Auto keystone"

    return-object p0

    .line 161
    :pswitch_27
    const-string p0, "Autofocus"

    return-object p0

    .line 160
    :pswitch_28
    const-string p0, "Brightness"

    return-object p0

    .line 159
    :pswitch_29
    const-string p0, "Picture"

    return-object p0

    .line 158
    :pswitch_2a
    const-string p0, "Fans"

    return-object p0

    .line 157
    :pswitch_2b
    const-string p0, "Laser temperature"

    return-object p0

    .line 156
    :pswitch_2c
    const-string p0, "CPU / load"

    return-object p0

    .line 155
    :pswitch_2d
    const-string p0, "  \u00b7  Iris "

    return-object p0

    .line 154
    :pswitch_2e
    const-string p0, "Brightness "

    return-object p0

    .line 153
    :pswitch_2f
    const-string p0, "Volume "

    return-object p0

    .line 152
    :pswitch_30
    const-string p0, "Arrows: position \u00b7 OK: save \u00b7 Back: cancel"

    return-object p0

    .line 151
    :pswitch_31
    const-string p0, "Select a native button in JMGO BUTTONS"

    return-object p0

    .line 150
    :pswitch_32
    const-string p0, "Move"

    return-object p0

    .line 149
    :pswitch_33
    const-string p0, "Replace"

    return-object p0

    .line 148
    :pswitch_34
    const-string p0, "Cancel"

    return-object p0

    .line 147
    :pswitch_35
    const-string p0, "Remove"

    return-object p0

    .line 146
    :pswitch_36
    const-string p0, "Session history"

    return-object p0

    .line 145
    :pswitch_37
    const-string p0, "Item already on dashboard or incompatible"

    return-object p0

    .line 144
    :pswitch_38
    const-string p0, "No adjacent free cells for this card"

    return-object p0

    .line 143
    :pswitch_39
    const-string p0, "AF on movement"

    return-object p0

    .line 142
    :pswitch_3a
    const-string p0, "Autofocus on movement"

    return-object p0

    .line 141
    :pswitch_3b
    const-string p0, "Add"

    return-object p0

    .line 140
    :pswitch_3c
    const-string p0, "Not enough space to move here"

    return-object p0

    .line 139
    :pswitch_3d
    const-string p0, "Dashboard"

    return-object p0

    .line 138
    :pswitch_3e
    const-string p0, " min"

    return-object p0

    .line 137
    :pswitch_3f
    const-string p0, "h"

    return-object p0

    .line 136
    :pswitch_40
    const-string p0, "d"

    return-object p0

    .line 135
    :pswitch_41
    const-string p0, "wk"

    return-object p0

    .line 134
    :pswitch_42
    const-string p0, "mo"

    return-object p0

    .line 133
    :pswitch_43
    const-string p0, "No reliable recent readings from all main sensors"

    return-object p0

    .line 132
    :pswitch_44
    const-string p0, "DMD, lasers and CPU within safe range"

    return-object p0

    .line 131
    :pswitch_45
    const-string p0, "CPU near overheating threshold"

    return-object p0

    .line 130
    :pswitch_46
    const-string p0, "Lasers near dimming threshold"

    return-object p0

    .line 129
    :pswitch_47
    const-string p0, "DMD near shutdown threshold"

    return-object p0

    .line 128
    :pswitch_48
    const-string p0, "Fan stopped while powered"

    return-object p0

    .line 127
    :pswitch_49
    const-string p0, "Collector is not updating readings"

    return-object p0

    .line 126
    :pswitch_4a
    const-string p0, "Waiting for data\u2026"

    return-object p0

    .line 125
    :pswitch_4b
    const-string p0, "Session \u00b7 \u2014"

    return-object p0

    .line 124
    :pswitch_4c
    return-object v0

    .line 123
    :pswitch_4d
    const-string p0, "SESSION PEAKS"

    return-object p0

    .line 122
    :pswitch_4e
    const-string p0, "N/A"

    return-object p0

    .line 121
    :pswitch_4f
    const-string p0, "OK"

    return-object p0

    .line 120
    :pswitch_50
    const-string p0, "WARNING"

    return-object p0

    .line 119
    :pswitch_51
    const-string p0, " MB"

    return-object p0

    .line 118
    :pswitch_52
    const-string p0, "Memory: "

    return-object p0

    .line 117
    :pswitch_53
    const-string p0, "MHz / RAM used"

    return-object p0

    .line 116
    :pswitch_54
    const-string p0, "Iris "

    return-object p0

    .line 115
    :pswitch_55
    const-string p0, "RGB current: \u2014"

    return-object p0

    .line 114
    :pswitch_56
    const-string p0, "Max."

    return-object p0

    .line 113
    :pswitch_57
    const-string p0, "% \u00b7 target "

    return-object p0

    .line 112
    :pswitch_58
    const-string p0, "Power "

    return-object p0

    .line 111
    :pswitch_59
    const-string p0, "Fan 1 / Fan 2"

    return-object p0

    .line 110
    :pswitch_5a
    const-string p0, "Laser sensors: \u2014"

    return-object p0

    .line 109
    :pswitch_5b
    const-string p0, "Until dimming: "

    return-object p0

    .line 108
    :pswitch_5c
    const-string p0, "Until shutdown: "

    return-object p0

    .line 107
    :pswitch_5d
    const-string p0, "DMD / lens, \u00b0C"

    return-object p0

    .line 106
    :pswitch_5e
    const-string p0, "Threshold "

    return-object p0

    .line 105
    :pswitch_5f
    const-string p0, "Frequency "

    return-object p0

    .line 104
    :pswitch_60
    const-string p0, "\u26a0 Throttling"

    return-object p0

    .line 103
    :pswitch_61
    const-string p0, "Session \u00b7 "

    return-object p0

    .line 102
    :pswitch_62
    const-string p0, "disconnected"

    return-object p0

    .line 101
    :pswitch_63
    const-string p0, "connected"

    return-object p0

    .line 100
    :pswitch_64
    const-string p0, "Session duration: \u2014"

    return-object p0

    .line 99
    :pswitch_65
    return-object v0

    .line 98
    :pswitch_66
    const-string p0, "Session peak readings"

    return-object p0

    .line 97
    :pswitch_67
    const-string p0, "Unable to open Bluetooth"

    return-object p0

    .line 96
    :pswitch_68
    const-string p0, "Unable to open Wi-Fi"

    return-object p0

    .line 95
    :pswitch_69
    const-string p0, "Fans, RPM"

    return-object p0

    .line 94
    :pswitch_6a
    const-string p0, "Lasers, \u00b0C"

    return-object p0

    .line 93
    :pswitch_6b
    const-string p0, "DMD / lens"

    return-object p0

    .line 92
    :pswitch_6c
    const-string p0, "CPU \u00b7 temperature / load"

    return-object p0

    .line 91
    :pswitch_6d
    const-string p0, "CPU / RAM"

    return-object p0

    .line 90
    :pswitch_6e
    const-string p0, "Laser brightness"

    return-object p0

    .line 89
    :pswitch_6f
    const-string p0, "JMGO Temp \u00b7 WARNING\n"

    return-object p0

    .line 88
    :pswitch_70
    const-string p0, "Test notification: diagnostics working"

    return-object p0

    .line 87
    :pswitch_71
    const-string p0, "CPU: throttling"

    return-object p0

    .line 86
    :pswitch_72
    const-string p0, "\u00b0 \u00b7 threshold "

    return-object p0

    .line 85
    :pswitch_73
    const-string p0, "Lasers "

    return-object p0

    .line 84
    :pswitch_74
    const-string p0, "No events yet. New entries appear during monitoring."

    return-object p0

    .line 83
    :pswitch_75
    const-string p0, "Normal: "

    return-object p0

    .line 82
    :pswitch_76
    const-string p0, "WARNING: "

    return-object p0

    .line 81
    :pswitch_77
    const-string p0, "No measurement history yet"

    return-object p0

    .line 80
    :pswitch_78
    const-string p0, "Frequency / max."

    return-object p0

    .line 79
    :pswitch_79
    const-string p0, "Load"

    return-object p0

    .line 78
    :pswitch_7a
    const-string p0, "F2"

    return-object p0

    .line 77
    :pswitch_7b
    const-string p0, "F1"

    return-object p0

    .line 76
    :pswitch_7c
    const-string p0, "Lasers"

    return-object p0

    .line 75
    :pswitch_7d
    const-string p0, "History: 7-day archive \u00b7 5 s in background"

    return-object p0

    .line 74
    :pswitch_7e
    const-string p0, "Log test event"

    return-object p0

    .line 73
    :pswitch_7f
    const-string p0, "DMD \u00b7 shutdown threshold"

    return-object p0

    .line 72
    :pswitch_80
    const-string p0, "Lasers \u00b7 dimming threshold"

    return-object p0

    .line 71
    :pswitch_81
    const-string p0, "CPU throttling"

    return-object p0

    .line 70
    :pswitch_82
    const-string p0, "CPU \u00b7 high temperature"

    return-object p0

    .line 69
    :pswitch_83
    const-string p0, "Events to log and display"

    return-object p0

    .line 68
    :pswitch_84
    const-string p0, "Only available system information is shown"

    return-object p0

    .line 67
    :pswitch_85
    const-string p0, "Waiting for data"

    return-object p0

    .line 66
    :pswitch_86
    const-string p0, "Projector \u00b7 system information"

    return-object p0

    .line 65
    :pswitch_87
    const-string p0, "Sensors unavailable"

    return-object p0

    .line 64
    :pswitch_88
    const-string p0, "System information unavailable"

    return-object p0

    .line 63
    :pswitch_89
    const-string p0, "Output"

    return-object p0

    .line 62
    :pswitch_8a
    const-string p0, " Hz"

    return-object p0

    .line 61
    :pswitch_8b
    const-string p0, "Storage"

    return-object p0

    .line 60
    :pswitch_8c
    const-string p0, " GB total"

    return-object p0

    .line 59
    :pswitch_8d
    const-string p0, "Memory"

    return-object p0

    .line 58
    :pswitch_8e
    const-string p0, " MB total"

    return-object p0

    .line 57
    :pswitch_8f
    const-string p0, "CPU frequency"

    return-object p0

    .line 56
    :pswitch_90
    const-string p0, " MHz"

    return-object p0

    .line 55
    :pswitch_91
    const-string p0, "Chip"

    return-object p0

    .line 54
    :pswitch_92
    const-string p0, "Firmware"

    return-object p0

    .line 53
    :pswitch_93
    const-string p0, "Model"

    return-object p0

    .line 52
    :pswitch_94
    const-string p0, "Unable to read telemetry"

    return-object p0

    .line 51
    :pswitch_95
    const-string p0, "Insufficient sensor data"

    return-object p0

    .line 50
    :pswitch_96
    const-string p0, "Warning: temperature or throttling"

    return-object p0

    .line 49
    :pswitch_97
    const-string p0, "No new readings"

    return-object p0

    .line 48
    :pswitch_98
    const-string p0, "Test logged \u00b7 see Log"

    return-object p0

    .line 47
    :pswitch_99
    const-string p0, "Banner check: test event"

    return-object p0

    .line 46
    :pswitch_9a
    const-string p0, "   On-screen banners"

    return-object p0

    .line 45
    :pswitch_9b
    const-string p0, "\u25cb Disabled"

    return-object p0

    .line 44
    :pswitch_9c
    const-string p0, "\u25cf Enabled"

    return-object p0

    .line 43
    :pswitch_9d
    const-string p0, "\u25cb  Disabled    "

    return-object p0

    .line 42
    :pswitch_9e
    const-string p0, "\u25cf  Enabled    "

    return-object p0

    .line 41
    :pswitch_9f
    const-string p0, "CPU \u00b7 % \u00b7 "

    return-object p0

    .line 40
    :pswitch_a0
    const-string p0, "Fans \u00b7 RPM \u00b7 "

    return-object p0

    .line 39
    :pswitch_a1
    const-string p0, "Temperatures \u00b7 \u00b0C \u00b7 "

    return-object p0

    .line 38
    :pswitch_a2
    const-string p0, "s"

    return-object p0

    .line 37
    :pswitch_a3
    const-string p0, "m "

    return-object p0

    .line 36
    :pswitch_a4
    const-string p0, "no history"

    return-object p0

    .line 35
    :pswitch_a5
    const-string p0, "Log: up to 100 events, stored locally during monitoring"

    return-object p0

    .line 34
    :pswitch_a6
    const-string p0, "No events yet"

    return-object p0

    .line 33
    :pswitch_a7
    const-string p0, "Events \u00b7 warning and recovery"

    return-object p0

    .line 32
    :pswitch_a8
    const-string p0, "7-day archive \u00b7 red markers: CPU throttling"

    return-object p0

    .line 31
    :pswitch_a9
    const-string p0, "CPU \u00b7 load / frequency, %"

    return-object p0

    .line 30
    :pswitch_aa
    const-string p0, "Fans \u00b7 RPM"

    return-object p0

    .line 29
    :pswitch_ab
    const-string p0, "Temperatures \u00b7 \u00b0C"

    return-object p0

    .line 28
    :pswitch_ac
    const-string p0, "   (OK \u2014 change)"

    return-object p0

    .line 27
    :pswitch_ad
    const-string p0, "History: "

    return-object p0

    .line 26
    :pswitch_ae
    const-string p0, "Single JMGO collector \u00b7 cooling unchanged"

    return-object p0

    .line 25
    :pswitch_af
    const-string p0, "Connecting to sensors\u2026"

    return-object p0

    .line 24
    :pswitch_b0
    const-string p0, "Temperatures \u00b7 cooling \u00b7 diagnostics"

    return-object p0

    .line 23
    :pswitch_b1
    const-string p0, "Log"

    return-object p0

    .line 22
    :pswitch_b2
    const-string p0, "Charts"

    return-object p0

    .line 21
    :pswitch_b3
    const-string p0, "System"

    return-object p0

    .line 20
    :pswitch_b4
    const-string p0, "Alerts"

    return-object p0

    .line 19
    :pswitch_b5
    const-string p0, "1 hour"

    return-object p0

    .line 18
    :pswitch_b6
    const-string p0, "7 days"

    return-object p0

    .line 17
    :pswitch_b7
    const-string p0, "24 hours"

    return-object p0

    .line 15
    :cond_2
    :goto_2
    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7c7c8331 -> :sswitch_b7
        -0x79b495db -> :sswitch_b6
        -0x797fc64d -> :sswitch_b5
        -0x75ae4abc -> :sswitch_b4
        -0x745b6d78 -> :sswitch_b3
        -0x71016c37 -> :sswitch_b2
        -0x7020847e -> :sswitch_b1
        -0x6ffe9b32 -> :sswitch_b0
        -0x6d18bf71 -> :sswitch_af
        -0x6a96697f -> :sswitch_ae
        -0x6a8bedfe -> :sswitch_ad
        -0x6a70309c -> :sswitch_ac
        -0x6a6c2e57 -> :sswitch_ab
        -0x69509a42 -> :sswitch_aa
        -0x67efc1ef -> :sswitch_a9
        -0x65d89bae -> :sswitch_a8
        -0x6439fba8 -> :sswitch_a7
        -0x610f8327 -> :sswitch_a6
        -0x5e4d8b27 -> :sswitch_a5
        -0x5c9b18cc -> :sswitch_a4
        -0x5c315add -> :sswitch_a3
        -0x5a625dfc -> :sswitch_a2
        -0x5a623c15 -> :sswitch_a1
        -0x5814409b -> :sswitch_a0
        -0x57efc64d -> :sswitch_9f
        -0x57a8a847 -> :sswitch_9e
        -0x51f14899 -> :sswitch_9d
        -0x510059cd -> :sswitch_9c
        -0x50947de4 -> :sswitch_9b
        -0x4fc73dff -> :sswitch_9a
        -0x4e877a4a -> :sswitch_99
        -0x4ad995ed -> :sswitch_98
        -0x4a764050 -> :sswitch_97
        -0x47ede1fc -> :sswitch_96
        -0x46f3450b -> :sswitch_95
        -0x46a18e5b -> :sswitch_94
        -0x45b10f16 -> :sswitch_93
        -0x45a9cb85 -> :sswitch_92
        -0x41a23d86 -> :sswitch_91
        -0x40c76e58 -> :sswitch_90
        -0x3f83fc8d -> :sswitch_8f
        -0x3e5d0d66 -> :sswitch_8e
        -0x3da166d1 -> :sswitch_8d
        -0x39d28648 -> :sswitch_8c
        -0x39ab8950 -> :sswitch_8b
        -0x33b7a31d -> :sswitch_8a
        -0x33597c12 -> :sswitch_89
        -0x32a7f4ca -> :sswitch_88
        -0x2aeda3a9 -> :sswitch_87
        -0x298b5bdd -> :sswitch_86
        -0x294a7043 -> :sswitch_85
        -0x29374704 -> :sswitch_84
        -0x28e3b823 -> :sswitch_83
        -0x287de63f -> :sswitch_82
        -0x287dc458 -> :sswitch_81
        -0x283f427d -> :sswitch_80
        -0x281f89ca -> :sswitch_7f
        -0x27ba24b7 -> :sswitch_7e
        -0x2744c25c -> :sswitch_7d
        -0x254950e1 -> :sswitch_7c
        -0x2481af2f -> :sswitch_7b
        -0x23bd3bc0 -> :sswitch_7a
        -0x22ab3263 -> :sswitch_79
        -0x2256a456 -> :sswitch_78
        -0x21a534ca -> :sswitch_77
        -0x2135983f -> :sswitch_76
        -0x1f8f5b99 -> :sswitch_75
        -0x1f3dd931 -> :sswitch_74
        -0x1f1495a8 -> :sswitch_73
        -0x1ef3d037 -> :sswitch_72
        -0x1d4ddd2c -> :sswitch_71
        -0x1ad25079 -> :sswitch_70
        -0x18d8863c -> :sswitch_6f
        -0x18b8d1e3 -> :sswitch_6e
        -0x179cebbe -> :sswitch_6d
        -0x1408050b -> :sswitch_6c
        -0x13e8bf29 -> :sswitch_6b
        -0x134a9f01 -> :sswitch_6a
        -0x12917fac -> :sswitch_69
        -0x112dc17b -> :sswitch_68
        -0x10a853a7 -> :sswitch_67
        -0xfb5940f -> :sswitch_66
        -0xf62e75c -> :sswitch_65
        -0x8b918b4 -> :sswitch_64
        -0x62dbf9a -> :sswitch_63
        -0x57d6f76 -> :sswitch_62
        -0x57d4d8f -> :sswitch_61
        -0x36d4ccf -> :sswitch_60
        -0x1175641 -> :sswitch_5f
        0x434 -> :sswitch_5e
        0x441 -> :sswitch_5d
        0x447 -> :sswitch_5c
        0x7e5f -> :sswitch_5b
        0x7e60 -> :sswitch_5a
        0x8364 -> :sswitch_59
        0x83bc -> :sswitch_58
        0xfab3 -> :sswitch_57
        0xfb95 -> :sswitch_56
        0xf7aa2 -> :sswitch_55
        0x101d6e -> :sswitch_54
        0x106be8 -> :sswitch_53
        0x106f9c -> :sswitch_52
        0x1e7b8f -> :sswitch_51
        0x1ef821 -> :sswitch_50
        0x2d1a029 -> :sswitch_4f
        0x350e24e -> :sswitch_4e
        0x39d3baf -> :sswitch_4d
        0x39f3c75 -> :sswitch_4c
        0x69a0338 -> :sswitch_4b
        0x77f44bb -> :sswitch_4a
        0x121112b9 -> :sswitch_49
        0x13ddb675 -> :sswitch_48
        0x13e565d9 -> :sswitch_47
        0x143e42d3 -> :sswitch_46
        0x145379d3 -> :sswitch_45
        0x14b468d0 -> :sswitch_44
        0x156341a0 -> :sswitch_43
        0x158c3634 -> :sswitch_42
        0x15bf3df2 -> :sswitch_41
        0x168e7c7c -> :sswitch_40
        0x18b59aab -> :sswitch_3f
        0x1ca3fcdd -> :sswitch_3e
        0x1cf900c8 -> :sswitch_3d
        0x1d7e04ce -> :sswitch_3c
        0x1db7d143 -> :sswitch_3b
        0x1fe530a1 -> :sswitch_3a
        0x20cce24a -> :sswitch_39
        0x22298dc8 -> :sswitch_38
        0x24b18729 -> :sswitch_37
        0x25438a9f -> :sswitch_36
        0x266756fb -> :sswitch_35
        0x2a5758a6 -> :sswitch_34
        0x2c0620c5 -> :sswitch_33
        0x2c2de9d6 -> :sswitch_32
        0x2c2de9d7 -> :sswitch_31
        0x2dffddf6 -> :sswitch_30
        0x2dffddf7 -> :sswitch_2f
        0x3075adeb -> :sswitch_2e
        0x31ab0981 -> :sswitch_2d
        0x31ffecd6 -> :sswitch_2c
        0x36c3357b -> :sswitch_2b
        0x36fa4735 -> :sswitch_2a
        0x39744e0b -> :sswitch_29
        0x3a4a461c -> :sswitch_28
        0x3a936f03 -> :sswitch_27
        0x3b5cf802 -> :sswitch_26
        0x3b5fcda2 -> :sswitch_25
        0x3be045b3 -> :sswitch_24
        0x3c6015e3 -> :sswitch_23
        0x3e398c1e -> :sswitch_22
        0x3e72905e -> :sswitch_21
        0x3eb4ab2b -> :sswitch_20
        0x3f2a2386 -> :sswitch_1f
        0x40eb5454 -> :sswitch_1e
        0x40f47c68 -> :sswitch_1d
        0x43a0d2a0 -> :sswitch_1c
        0x449106b0 -> :sswitch_1b
        0x45489a8e -> :sswitch_1a
        0x4548ac7a -> :sswitch_19
        0x460f6f4a -> :sswitch_18
        0x48998aa9 -> :sswitch_17
        0x49aa4db1 -> :sswitch_16
        0x4c2b71a8 -> :sswitch_15
        0x4e176f13 -> :sswitch_14
        0x52099246 -> :sswitch_13
        0x52e7ac8f -> :sswitch_12
        0x5558f737 -> :sswitch_11
        0x5703be62 -> :sswitch_10
        0x58c68a21 -> :sswitch_f
        0x5a2929c3 -> :sswitch_e
        0x5c652a7e -> :sswitch_d
        0x5d832d0a -> :sswitch_c
        0x61970936 -> :sswitch_b
        0x64fc9c2b -> :sswitch_a
        0x65970e69 -> :sswitch_9
        0x66878f3c -> :sswitch_8
        0x66f289bb -> :sswitch_7
        0x68658df8 -> :sswitch_6
        0x6c8962f8 -> :sswitch_5
        0x6cb7e936 -> :sswitch_4
        0x6ef54ed9 -> :sswitch_3
        0x7593a18c -> :sswitch_2
        0x767aaef5 -> :sswitch_1
        0x7a140d97 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b7
        :pswitch_b6
        :pswitch_b5
        :pswitch_b4
        :pswitch_b3
        :pswitch_b2
        :pswitch_b1
        :pswitch_b0
        :pswitch_af
        :pswitch_ae
        :pswitch_ad
        :pswitch_ac
        :pswitch_ab
        :pswitch_aa
        :pswitch_a9
        :pswitch_a8
        :pswitch_a7
        :pswitch_a6
        :pswitch_a5
        :pswitch_a4
        :pswitch_a3
        :pswitch_a2
        :pswitch_a1
        :pswitch_a0
        :pswitch_9f
        :pswitch_9e
        :pswitch_9d
        :pswitch_9c
        :pswitch_9b
        :pswitch_9a
        :pswitch_99
        :pswitch_98
        :pswitch_97
        :pswitch_96
        :pswitch_95
        :pswitch_94
        :pswitch_93
        :pswitch_92
        :pswitch_91
        :pswitch_90
        :pswitch_8f
        :pswitch_8e
        :pswitch_8d
        :pswitch_8c
        :pswitch_8b
        :pswitch_8a
        :pswitch_89
        :pswitch_88
        :pswitch_87
        :pswitch_86
        :pswitch_85
        :pswitch_84
        :pswitch_83
        :pswitch_82
        :pswitch_81
        :pswitch_80
        :pswitch_7f
        :pswitch_7e
        :pswitch_7d
        :pswitch_7c
        :pswitch_7b
        :pswitch_7a
        :pswitch_79
        :pswitch_78
        :pswitch_77
        :pswitch_76
        :pswitch_75
        :pswitch_74
        :pswitch_73
        :pswitch_72
        :pswitch_71
        :pswitch_70
        :pswitch_6f
        :pswitch_6e
        :pswitch_6d
        :pswitch_6c
        :pswitch_6b
        :pswitch_6a
        :pswitch_69
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static locale()Ljava/util/Locale;
    .locals 3

    .line 7
    :try_start_0
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 8
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    return-object v0

    .line 9
    :cond_0
    iget-object v1, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    if-eqz v1, :cond_1

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 10
    :catch_0
    move-exception v0

    :cond_1
    nop

    .line 11
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method public static tr(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 13
    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->locale()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->forLanguage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
