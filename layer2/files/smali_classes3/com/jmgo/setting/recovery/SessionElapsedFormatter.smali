.class public final Lcom/jmgo/setting/recovery/SessionElapsedFormatter;
.super Ljava/lang/Object;
.source "SessionElapsedFormatter.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static append(Ljava/lang/StringBuilder;JLjava/lang/String;)V
    .locals 2

    .line 45
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    return-void

    .line 46
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x20

    if-lez v0, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 47
    :cond_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    return-void
.end method

.method public static format(JJ)Ljava/lang/String;
    .locals 10

    .line 14
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-lez v2, :cond_6

    cmp-long v2, p2, p0

    if-gez v2, :cond_0

    goto/16 :goto_1

    .line 16
    :cond_0
    sub-long/2addr p2, p0

    .line 17
    const-wide/16 v2, 0x3c

    div-long v4, p2, v2

    rem-long/2addr p2, v2

    const-wide/16 v6, 0x1e

    cmp-long p2, p2, v6

    if-ltz p2, :cond_1

    const-wide/16 p2, 0x1

    goto :goto_0

    :cond_1
    move-wide p2, v0

    :goto_0
    add-long/2addr v4, p2

    .line 18
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object p2

    .line 19
    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochSecond(J)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object p0

    .line 20
    invoke-virtual {p0, v4, v5}, Ljava/time/ZonedDateTime;->plusMinutes(J)Ljava/time/ZonedDateTime;

    move-result-object p1

    .line 21
    sget-object p2, Ljava/time/temporal/ChronoUnit;->MONTHS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {p2, p0, p1}, Ljava/time/temporal/ChronoUnit;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)J

    move-result-wide p2

    .line 22
    invoke-virtual {p0, p2, p3}, Ljava/time/ZonedDateTime;->plusMonths(J)Ljava/time/ZonedDateTime;

    move-result-object p0

    .line 23
    sget-object v4, Ljava/time/temporal/ChronoUnit;->WEEKS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v4, p0, p1}, Ljava/time/temporal/ChronoUnit;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)J

    move-result-wide v4

    .line 24
    invoke-virtual {p0, v4, v5}, Ljava/time/ZonedDateTime;->plusWeeks(J)Ljava/time/ZonedDateTime;

    move-result-object p0

    .line 25
    sget-object v6, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v6, p0, p1}, Ljava/time/temporal/ChronoUnit;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)J

    move-result-wide v6

    .line 26
    invoke-virtual {p0, v6, v7}, Ljava/time/ZonedDateTime;->plusDays(J)Ljava/time/ZonedDateTime;

    move-result-object p0

    .line 27
    invoke-static {p0, p1}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Duration;->toMinutes()J

    move-result-wide p0

    .line 28
    div-long v8, p0, v2

    .line 29
    rem-long/2addr p0, v2

    .line 31
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 32
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s625:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p2, p3, v3}, Lcom/jmgo/setting/recovery/SessionElapsedFormatter;->append(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 33
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s626:Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, v4, v5, p2}, Lcom/jmgo/setting/recovery/SessionElapsedFormatter;->append(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 34
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s627:Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, v6, v7, p2}, Lcom/jmgo/setting/recovery/SessionElapsedFormatter;->append(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 35
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s628:Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, v8, v9, p2}, Lcom/jmgo/setting/recovery/SessionElapsedFormatter;->append(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    .line 36
    cmp-long p2, p0, v0

    if-gtz p2, :cond_2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    if-nez p2, :cond_5

    .line 37
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    if-lez p2, :cond_3

    const/16 p2, 0x20

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 38
    :cond_3
    cmp-long p2, v8, v0

    if-lez p2, :cond_4

    const-wide/16 p2, 0xa

    cmp-long p2, p0, p2

    if-gez p2, :cond_4

    const/16 p2, 0x30

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 39
    :cond_4
    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s274:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    :cond_5
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 14
    :cond_6
    :goto_1
    const-string p0, "\u2014"

    return-object p0
.end method
