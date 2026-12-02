.class public final Lcom/jmgo/setting/recovery/ProjectorHealthState;
.super Ljava/lang/Object;
.source "ProjectorHealthState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;
    }
.end annotation


# static fields
.field public static final OK:I = 0x1

.field public static final UNKNOWN:I = 0x0

.field public static final WARNING:I = 0x2


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static evaluate(DDDDDDZZZZ)Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;
    .locals 8

    .line 23
    const/4 v0, 0x0

    const/4 v1, 0x0

    if-nez p14, :cond_0

    new-instance v2, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s525:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3, v1}, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;-><init>(ILjava/lang/String;Lcom/jmgo/setting/recovery/ProjectorHealthState$1;)V

    return-object v2

    .line 24
    :cond_0
    const/4 v2, 0x2

    if-eqz p12, :cond_1

    new-instance v0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s254:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;-><init>(ILjava/lang/String;Lcom/jmgo/setting/recovery/ProjectorHealthState$1;)V

    return-object v0

    .line 25
    :cond_1
    if-eqz p15, :cond_2

    new-instance v0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s526:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;-><init>(ILjava/lang/String;Lcom/jmgo/setting/recovery/ProjectorHealthState$1;)V

    return-object v0

    .line 26
    :cond_2
    if-eqz p13, :cond_3

    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_3

    const-wide/high16 v3, 0x4008000000000000L    # 3.0

    sub-double v3, p2, v3

    cmpl-double v3, p0, v3

    if-ltz v3, :cond_3

    .line 28
    new-instance v0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s527:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;-><init>(ILjava/lang/String;Lcom/jmgo/setting/recovery/ProjectorHealthState$1;)V

    return-object v0

    .line 29
    :cond_3
    if-eqz p13, :cond_4

    invoke-static {p4, p5}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static {p6, p7}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_4

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    sub-double v3, p6, v3

    cmpl-double v3, p4, v3

    if-ltz v3, :cond_4

    .line 31
    new-instance v0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s528:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;-><init>(ILjava/lang/String;Lcom/jmgo/setting/recovery/ProjectorHealthState$1;)V

    return-object v0

    .line 32
    :cond_4
    invoke-static/range {p10 .. p11}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    if-eqz v3, :cond_5

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    cmpl-double v3, p10, v6

    if-lez v3, :cond_5

    .line 33
    sub-double v6, p10, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    goto :goto_0

    :cond_5
    nop

    .line 34
    :goto_0
    invoke-static/range {p8 .. p9}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_6

    cmpl-double v3, p8, v4

    if-ltz v3, :cond_6

    .line 35
    new-instance v0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s529:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;-><init>(ILjava/lang/String;Lcom/jmgo/setting/recovery/ProjectorHealthState$1;)V

    return-object v0

    .line 36
    :cond_6
    if-eqz p14, :cond_8

    if-eqz p13, :cond_8

    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 37
    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-static {p4, p5}, Ljava/lang/Double;->isFinite(D)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 38
    invoke-static {p6, p7}, Ljava/lang/Double;->isFinite(D)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-static/range {p8 .. p9}, Ljava/lang/Double;->isFinite(D)Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_1

    .line 40
    :cond_7
    new-instance v0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    const/4 v2, 0x1

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s530:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3, v1}, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;-><init>(ILjava/lang/String;Lcom/jmgo/setting/recovery/ProjectorHealthState$1;)V

    return-object v0

    .line 39
    :cond_8
    :goto_1
    new-instance v2, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s531:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3, v1}, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;-><init>(ILjava/lang/String;Lcom/jmgo/setting/recovery/ProjectorHealthState$1;)V

    return-object v2
.end method
