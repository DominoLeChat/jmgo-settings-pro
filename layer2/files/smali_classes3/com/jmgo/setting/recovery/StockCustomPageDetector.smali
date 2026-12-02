.class public final Lcom/jmgo/setting/recovery/StockCustomPageDetector;
.super Ljava/lang/Object;
.source "StockCustomPageDetector.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findAction(Landroid/accessibilityservice/AccessibilityService;)Ljava/lang/String;
    .locals 3

    .line 10
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 11
    :cond_0
    nop

    .line 13
    :try_start_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    .line 14
    if-nez p0, :cond_1

    return-object v0

    .line 15
    :cond_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    .line 16
    if-eqz v1, :cond_a

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.jmgo.setting.x"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_3

    .line 17
    :cond_2
    const/4 v1, 0x0

    filled-new-array {v1}, [I

    move-result-object v2

    invoke-static {p0, v1, v2}, Lcom/jmgo/setting/recovery/StockCustomPageDetector;->scan(Landroid/view/accessibility/AccessibilityNodeInfo;I[I)Ljava/lang/String;

    move-result-object p0

    .line 18
    if-nez p0, :cond_3

    return-object v0

    .line 19
    :cond_3
    const-string v1, "\u84dd\u8272"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "\u0421\u0438\u043d\u044f\u044f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "Blue"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    .line 21
    :cond_4
    const-string v1, "\u7eff\u8272"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "\u0417\u0435\u043b\u0451\u043d\u0430\u044f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "Green"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    .line 23
    :cond_5
    const-string v1, "\u9ec4\u8272"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "\u0416\u0451\u043b\u0442\u0430\u044f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "Yellow"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_6

    goto :goto_0

    .line 25
    :cond_6
    goto :goto_4

    .line 24
    :cond_7
    :goto_0
    const-string p0, "com.jmgo.action.CUSTOM_APP_YELLOW"

    return-object p0

    .line 22
    :cond_8
    :goto_1
    const-string p0, "com.jmgo.action.CUSTOM_APP_GREEN"

    return-object p0

    .line 20
    :cond_9
    :goto_2
    const-string p0, "com.jmgo.action.CUSTOM_APP_BLUE"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 16
    :cond_a
    :goto_3
    return-object v0

    .line 25
    :catch_0
    move-exception p0

    const-string v1, "JMGO-RemoteKeys"

    const-string v2, "OEM page title probe failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    :goto_4
    return-object v0
.end method

.method private static scan(Landroid/view/accessibility/AccessibilityNodeInfo;I[I)Ljava/lang/String;
    .locals 4

    .line 29
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    const/16 v1, 0xa

    if-gt p1, v1, :cond_7

    const/4 v1, 0x0

    aget v2, p2, v1

    add-int/lit8 v3, v2, 0x1

    aput v3, p2, v1

    const/16 v3, 0x78

    if-le v2, v3, :cond_0

    goto/16 :goto_2

    .line 30
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 31
    if-eqz v2, :cond_3

    .line 32
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 33
    const-string v3, "\u81ea\u5b9a\u4e49"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "\u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "\u043a\u043d\u043e\u043f\u043a"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 34
    :cond_1
    const-string v3, "\u84dd\u8272"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "\u7eff\u8272"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "\u9ec4\u8272"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 35
    const-string v3, "\u0421\u0438\u043d\u044f\u044f"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "\u0417\u0435\u043b\u0451\u043d\u0430\u044f"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "\u0416\u0451\u043b\u0442\u0430\u044f"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 36
    const-string v3, "Blue"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "Green"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "Yellow"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    return-object v2

    .line 38
    :cond_3
    nop

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 39
    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 40
    if-nez v2, :cond_4

    goto :goto_1

    .line 42
    :cond_4
    add-int/lit8 v3, p1, 0x1

    :try_start_0
    invoke-static {v2, v3, p2}, Lcom/jmgo/setting/recovery/StockCustomPageDetector;->scan(Landroid/view/accessibility/AccessibilityNodeInfo;I[I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    if-eqz v3, :cond_5

    .line 44
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 43
    return-object v3

    .line 44
    :cond_5
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 38
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 44
    :catchall_0
    move-exception p0

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    throw p0

    .line 46
    :cond_6
    return-object v0

    .line 29
    :cond_7
    :goto_2
    return-object v0
.end method
