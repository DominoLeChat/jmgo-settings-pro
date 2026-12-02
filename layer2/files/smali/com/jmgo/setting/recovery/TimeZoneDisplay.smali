.class public final Lcom/jmgo/setting/recovery/TimeZoneDisplay;
.super Ljava/lang/Object;
.source "TimeZoneDisplay.java"


# direct methods
.method private static getEnglishCity(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "Asia/Shanghai"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "Shanghai"

    return-object v0

    :cond_0
    const-string v0, "Asia/Hong_Kong"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "Hong Kong"

    return-object v0

    :cond_1
    const-string v0, "Asia/Taipei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "Taipei"

    return-object v0

    :cond_2
    const-string v0, "Asia/Seoul"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "Seoul"

    return-object v0

    :cond_3
    const-string v0, "Asia/Tokyo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "Tokyo"

    return-object v0

    :cond_4
    const-string v0, "America/Denver"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "Denver"

    return-object v0

    :cond_5
    const-string v0, "America/Costa_Rica"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "Costa Rica"

    return-object v0

    :cond_6
    const-string v0, "America/Chicago"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "Chicago"

    return-object v0

    :cond_7
    const-string v0, "America/Mexico_City"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v0, "Mexico City"

    return-object v0

    :cond_8
    const-string v0, "America/Regina"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v0, "Regina"

    return-object v0

    :cond_9
    const-string v0, "Pacific/Majuro"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v0, "Majuro"

    return-object v0

    :cond_a
    const-string v0, "Pacific/Midway"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v0, "Midway"

    return-object v0

    :cond_b
    const-string v0, "Pacific/Honolulu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string v0, "Honolulu"

    return-object v0

    :cond_c
    const-string v0, "America/Anchorage"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v0, "Anchorage"

    return-object v0

    :cond_d
    const-string v0, "America/Los_Angeles"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v0, "Los Angeles"

    return-object v0

    :cond_e
    const-string v0, "America/Tijuana"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v0, "Tijuana"

    return-object v0

    :cond_f
    const-string v0, "America/Phoenix"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v0, "Phoenix"

    return-object v0

    :cond_10
    const-string v0, "America/Chihuahua"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v0, "Chihuahua"

    return-object v0

    :cond_11
    const-string v0, "America/Bogota"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v0, "Bogota"

    return-object v0

    :cond_12
    const-string v0, "America/New_York"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v0, "New York"

    return-object v0

    :cond_13
    const-string v0, "America/Caracas"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v0, "Caracas"

    return-object v0

    :cond_14
    const-string v0, "America/Barbados"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "Barbados"

    return-object v0

    :cond_15
    const-string v0, "America/Manaus"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v0, "Manaus"

    return-object v0

    :cond_16
    const-string v0, "America/Santiago"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v0, "Santiago"

    return-object v0

    :cond_17
    const-string v0, "America/St_Johns"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    const-string v0, "St. Johns"

    return-object v0

    :cond_18
    const-string v0, "America/Sao_Paulo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    const-string v0, "Sao Paulo"

    return-object v0

    :cond_19
    const-string v0, "America/Argentina/Buenos_Aires"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v0, "Buenos Aires"

    return-object v0

    :cond_1a
    const-string v0, "America/Godthab"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v0, "Nuuk"

    return-object v0

    :cond_1b
    const-string v0, "America/Montevideo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const-string v0, "Montevideo"

    return-object v0

    :cond_1c
    const-string v0, "Atlantic/South_Georgia"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    const-string v0, "South Georgia"

    return-object v0

    :cond_1d
    const-string v0, "Atlantic/Azores"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    const-string v0, "Azores"

    return-object v0

    :cond_1e
    const-string v0, "Atlantic/Cape_Verde"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const-string v0, "Cape Verde"

    return-object v0

    :cond_1f
    const-string v0, "Africa/Casablanca"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    const-string v0, "Casablanca"

    return-object v0

    :cond_20
    const-string v0, "Europe/London"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    const-string v0, "London"

    return-object v0

    :cond_21
    const-string v0, "Europe/Amsterdam"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v0, "Amsterdam"

    return-object v0

    :cond_22
    const-string v0, "Europe/Belgrade"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v0, "Belgrade"

    return-object v0

    :cond_23
    const-string v0, "Europe/Brussels"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    const-string v0, "Brussels"

    return-object v0

    :cond_24
    const-string v0, "Europe/Sarajevo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    const-string v0, "Sarajevo"

    return-object v0

    :cond_25
    const-string v0, "Africa/Windhoek"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    const-string v0, "Windhoek"

    return-object v0

    :cond_26
    const-string v0, "Africa/Brazzaville"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    const-string v0, "Brazzaville"

    return-object v0

    :cond_27
    const-string v0, "Asia/Amman"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    const-string v0, "Amman"

    return-object v0

    :cond_28
    const-string v0, "Europe/Athens"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    const-string v0, "Athens"

    return-object v0

    :cond_29
    const-string v0, "Asia/Beirut"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    const-string v0, "Beirut"

    return-object v0

    :cond_2a
    const-string v0, "Africa/Cairo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    const-string v0, "Cairo"

    return-object v0

    :cond_2b
    const-string v0, "Europe/Helsinki"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    const-string v0, "Helsinki"

    return-object v0

    :cond_2c
    const-string v0, "Asia/Jerusalem"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    const-string v0, "Jerusalem"

    return-object v0

    :cond_2d
    const-string v0, "Europe/Minsk"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    const-string v0, "Minsk"

    return-object v0

    :cond_2e
    const-string v0, "Africa/Harare"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string v0, "Harare"

    return-object v0

    :cond_2f
    const-string v0, "Asia/Baghdad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    const-string v0, "Baghdad"

    return-object v0

    :cond_30
    const-string v0, "Europe/Moscow"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    const-string v0, "Moscow"

    return-object v0

    :cond_31
    const-string v0, "Asia/Kuwait"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    const-string v0, "Kuwait"

    return-object v0

    :cond_32
    const-string v0, "Africa/Nairobi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const-string v0, "Nairobi"

    return-object v0

    :cond_33
    const-string v0, "Asia/Tehran"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    const-string v0, "Tehran"

    return-object v0

    :cond_34
    const-string v0, "Asia/Baku"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    const-string v0, "Baku"

    return-object v0

    :cond_35
    const-string v0, "Asia/Tbilisi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    const-string v0, "Tbilisi"

    return-object v0

    :cond_36
    const-string v0, "Asia/Yerevan"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    const-string v0, "Yerevan"

    return-object v0

    :cond_37
    const-string v0, "Asia/Dubai"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string v0, "Dubai"

    return-object v0

    :cond_38
    const-string v0, "Asia/Kabul"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    const-string v0, "Kabul"

    return-object v0

    :cond_39
    const-string v0, "Asia/Karachi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    const-string v0, "Karachi"

    return-object v0

    :cond_3a
    const-string v0, "Asia/Oral"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    const-string v0, "Oral"

    return-object v0

    :cond_3b
    const-string v0, "Asia/Yekaterinburg"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    const-string v0, "Yekaterinburg"

    return-object v0

    :cond_3c
    const-string v0, "Asia/Calcutta"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    const-string v0, "Kolkata"

    return-object v0

    :cond_3d
    const-string v0, "Asia/Colombo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    const-string v0, "Colombo"

    return-object v0

    :cond_3e
    const-string v0, "Asia/Katmandu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    const-string v0, "Kathmandu"

    return-object v0

    :cond_3f
    const-string v0, "Asia/Almaty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    const-string v0, "Almaty"

    return-object v0

    :cond_40
    const-string v0, "Asia/Rangoon"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    const-string v0, "Yangon"

    return-object v0

    :cond_41
    const-string v0, "Asia/Krasnoyarsk"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    const-string v0, "Krasnoyarsk"

    return-object v0

    :cond_42
    const-string v0, "Asia/Bangkok"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    const-string v0, "Bangkok"

    return-object v0

    :cond_43
    const-string v0, "Asia/Irkutsk"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_44

    const-string v0, "Irkutsk"

    return-object v0

    :cond_44
    const-string v0, "Asia/Kuala_Lumpur"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    const-string v0, "Kuala Lumpur"

    return-object v0

    :cond_45
    const-string v0, "Australia/Perth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    const-string v0, "Perth"

    return-object v0

    :cond_46
    const-string v0, "Asia/Yakutsk"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    const-string v0, "Yakutsk"

    return-object v0

    :cond_47
    const-string v0, "Australia/Adelaide"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    const-string v0, "Adelaide"

    return-object v0

    :cond_48
    const-string v0, "Australia/Darwin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    const-string v0, "Darwin"

    return-object v0

    :cond_49
    const-string v0, "Australia/Brisbane"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    const-string v0, "Brisbane"

    return-object v0

    :cond_4a
    const-string v0, "Australia/Hobart"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    const-string v0, "Hobart"

    return-object v0

    :cond_4b
    const-string v0, "Australia/Sydney"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4c

    const-string v0, "Sydney"

    return-object v0

    :cond_4c
    const-string v0, "Asia/Vladivostok"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    const-string v0, "Vladivostok"

    return-object v0

    :cond_4d
    const-string v0, "Pacific/Guam"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4e

    const-string v0, "Guam"

    return-object v0

    :cond_4e
    const-string v0, "Asia/Magadan"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    const-string v0, "Magadan"

    return-object v0

    :cond_4f
    const-string v0, "Pacific/Auckland"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50

    const-string v0, "Auckland"

    return-object v0

    :cond_50
    const-string v0, "Pacific/Fiji"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_51

    const-string v0, "Fiji"

    return-object v0

    :cond_51
    const-string v0, "Pacific/Tongatapu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    const-string v0, "Nuku\'alofa"

    return-object v0

    :cond_52
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ru"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/jmgo/setting/recovery/TimeZoneDisplay;->getRussianCity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/jmgo/setting/recovery/TimeZoneDisplay;->getEnglishCity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, p1

    :goto_0
    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v2

    const-string v3, "+"

    if-gez v2, :cond_2

    const-string v3, "-"

    :cond_2
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const v4, 0x36ee80

    div-int v4, v2, v4

    const v0, 0x36ee80

    rem-int v2, v2, v0

    const v0, 0xea60

    div-int v2, v2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " UTC "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    if-ge v2, v1, :cond_3

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4
    const-string v0, ""

    return-object v0
.end method

.method private static getRussianCity(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "Asia/Shanghai"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "\u0428\u0430\u043d\u0445\u0430\u0439"

    return-object v0

    :cond_0
    const-string v0, "Asia/Hong_Kong"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "\u0413\u043e\u043d\u043a\u043e\u043d\u0433"

    return-object v0

    :cond_1
    const-string v0, "Asia/Taipei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "\u0422\u0430\u0439\u0431\u044d\u0439"

    return-object v0

    :cond_2
    const-string v0, "Asia/Seoul"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "\u0421\u0435\u0443\u043b"

    return-object v0

    :cond_3
    const-string v0, "Asia/Tokyo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "\u0422\u043e\u043a\u0438\u043e"

    return-object v0

    :cond_4
    const-string v0, "America/Denver"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "\u0414\u0435\u043d\u0432\u0435\u0440"

    return-object v0

    :cond_5
    const-string v0, "America/Costa_Rica"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "\u041a\u043e\u0441\u0442\u0430-\u0420\u0438\u043a\u0430"

    return-object v0

    :cond_6
    const-string v0, "America/Chicago"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "\u0427\u0438\u043a\u0430\u0433\u043e"

    return-object v0

    :cond_7
    const-string v0, "America/Mexico_City"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v0, "\u041c\u0435\u0445\u0438\u043a\u043e"

    return-object v0

    :cond_8
    const-string v0, "America/Regina"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v0, "\u0420\u0435\u0434\u0436\u0430\u0439\u043d\u0430"

    return-object v0

    :cond_9
    const-string v0, "Pacific/Majuro"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v0, "\u041c\u0430\u0434\u0436\u0443\u0440\u043e"

    return-object v0

    :cond_a
    const-string v0, "Pacific/Midway"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v0, "\u041c\u0438\u0434\u0443\u044d\u0439"

    return-object v0

    :cond_b
    const-string v0, "Pacific/Honolulu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string v0, "\u0413\u043e\u043d\u043e\u043b\u0443\u043b\u0443"

    return-object v0

    :cond_c
    const-string v0, "America/Anchorage"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v0, "\u0410\u043d\u043a\u043e\u0440\u0438\u0434\u0436"

    return-object v0

    :cond_d
    const-string v0, "America/Los_Angeles"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v0, "\u041b\u043e\u0441-\u0410\u043d\u0434\u0436\u0435\u043b\u0435\u0441"

    return-object v0

    :cond_e
    const-string v0, "America/Tijuana"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v0, "\u0422\u0438\u0445\u0443\u0430\u043d\u0430"

    return-object v0

    :cond_f
    const-string v0, "America/Phoenix"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v0, "\u0424\u0438\u043d\u0438\u043a\u0441"

    return-object v0

    :cond_10
    const-string v0, "America/Chihuahua"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v0, "\u0427\u0438\u0443\u0430\u0443\u0430"

    return-object v0

    :cond_11
    const-string v0, "America/Bogota"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v0, "\u0411\u043e\u0433\u043e\u0442\u0430"

    return-object v0

    :cond_12
    const-string v0, "America/New_York"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v0, "\u041d\u044c\u044e-\u0419\u043e\u0440\u043a"

    return-object v0

    :cond_13
    const-string v0, "America/Caracas"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v0, "\u041a\u0430\u0440\u0430\u043a\u0430\u0441"

    return-object v0

    :cond_14
    const-string v0, "America/Barbados"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "\u0411\u0430\u0440\u0431\u0430\u0434\u043e\u0441"

    return-object v0

    :cond_15
    const-string v0, "America/Manaus"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v0, "\u041c\u0430\u043d\u0430\u0443\u0441"

    return-object v0

    :cond_16
    const-string v0, "America/Santiago"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v0, "\u0421\u0430\u043d\u0442\u044c\u044f\u0433\u043e"

    return-object v0

    :cond_17
    const-string v0, "America/St_Johns"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    const-string v0, "\u0421\u0435\u043d\u0442-\u0414\u0436\u043e\u043d\u0441"

    return-object v0

    :cond_18
    const-string v0, "America/Sao_Paulo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    const-string v0, "\u0421\u0430\u043d-\u041f\u0430\u0443\u043b\u0443"

    return-object v0

    :cond_19
    const-string v0, "America/Argentina/Buenos_Aires"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v0, "\u0411\u0443\u044d\u043d\u043e\u0441-\u0410\u0439\u0440\u0435\u0441"

    return-object v0

    :cond_1a
    const-string v0, "America/Godthab"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v0, "\u041d\u0443\u0443\u043a"

    return-object v0

    :cond_1b
    const-string v0, "America/Montevideo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const-string v0, "\u041c\u043e\u043d\u0442\u0435\u0432\u0438\u0434\u0435\u043e"

    return-object v0

    :cond_1c
    const-string v0, "Atlantic/South_Georgia"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    const-string v0, "\u042e\u0436\u043d\u0430\u044f \u0413\u0435\u043e\u0440\u0433\u0438\u044f"

    return-object v0

    :cond_1d
    const-string v0, "Atlantic/Azores"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    const-string v0, "\u0410\u0437\u043e\u0440\u0441\u043a\u0438\u0435 \u043e\u0441\u0442\u0440\u043e\u0432\u0430"

    return-object v0

    :cond_1e
    const-string v0, "Atlantic/Cape_Verde"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const-string v0, "\u041a\u0430\u0431\u043e-\u0412\u0435\u0440\u0434\u0435"

    return-object v0

    :cond_1f
    const-string v0, "Africa/Casablanca"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    const-string v0, "\u041a\u0430\u0441\u0430\u0431\u043b\u0430\u043d\u043a\u0430"

    return-object v0

    :cond_20
    const-string v0, "Europe/London"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    const-string v0, "\u041b\u043e\u043d\u0434\u043e\u043d"

    return-object v0

    :cond_21
    const-string v0, "Europe/Amsterdam"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v0, "\u0410\u043c\u0441\u0442\u0435\u0440\u0434\u0430\u043c"

    return-object v0

    :cond_22
    const-string v0, "Europe/Belgrade"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v0, "\u0411\u0435\u043b\u0433\u0440\u0430\u0434"

    return-object v0

    :cond_23
    const-string v0, "Europe/Brussels"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    const-string v0, "\u0411\u0440\u044e\u0441\u0441\u0435\u043b\u044c"

    return-object v0

    :cond_24
    const-string v0, "Europe/Sarajevo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    const-string v0, "\u0421\u0430\u0440\u0430\u0435\u0432\u043e"

    return-object v0

    :cond_25
    const-string v0, "Africa/Windhoek"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    const-string v0, "\u0412\u0438\u043d\u0434\u0445\u0443\u043a"

    return-object v0

    :cond_26
    const-string v0, "Africa/Brazzaville"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    const-string v0, "\u0411\u0440\u0430\u0437\u0437\u0430\u0432\u0438\u043b\u044c"

    return-object v0

    :cond_27
    const-string v0, "Asia/Amman"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    const-string v0, "\u0410\u043c\u043c\u0430\u043d"

    return-object v0

    :cond_28
    const-string v0, "Europe/Athens"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    const-string v0, "\u0410\u0444\u0438\u043d\u044b"

    return-object v0

    :cond_29
    const-string v0, "Asia/Beirut"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    const-string v0, "\u0411\u0435\u0439\u0440\u0443\u0442"

    return-object v0

    :cond_2a
    const-string v0, "Africa/Cairo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    const-string v0, "\u041a\u0430\u0438\u0440"

    return-object v0

    :cond_2b
    const-string v0, "Europe/Helsinki"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    const-string v0, "\u0425\u0435\u043b\u044c\u0441\u0438\u043d\u043a\u0438"

    return-object v0

    :cond_2c
    const-string v0, "Asia/Jerusalem"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    const-string v0, "\u0418\u0435\u0440\u0443\u0441\u0430\u043b\u0438\u043c"

    return-object v0

    :cond_2d
    const-string v0, "Europe/Minsk"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    const-string v0, "\u041c\u0438\u043d\u0441\u043a"

    return-object v0

    :cond_2e
    const-string v0, "Africa/Harare"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string v0, "\u0425\u0430\u0440\u0430\u0440\u0435"

    return-object v0

    :cond_2f
    const-string v0, "Asia/Baghdad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    const-string v0, "\u0411\u0430\u0433\u0434\u0430\u0434"

    return-object v0

    :cond_30
    const-string v0, "Europe/Moscow"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    const-string v0, "\u041c\u043e\u0441\u043a\u0432\u0430"

    return-object v0

    :cond_31
    const-string v0, "Asia/Kuwait"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    const-string v0, "\u042d\u043b\u044c-\u041a\u0443\u0432\u0435\u0439\u0442"

    return-object v0

    :cond_32
    const-string v0, "Africa/Nairobi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const-string v0, "\u041d\u0430\u0439\u0440\u043e\u0431\u0438"

    return-object v0

    :cond_33
    const-string v0, "Asia/Tehran"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    const-string v0, "\u0422\u0435\u0433\u0435\u0440\u0430\u043d"

    return-object v0

    :cond_34
    const-string v0, "Asia/Baku"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    const-string v0, "\u0411\u0430\u043a\u0443"

    return-object v0

    :cond_35
    const-string v0, "Asia/Tbilisi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    const-string v0, "\u0422\u0431\u0438\u043b\u0438\u0441\u0438"

    return-object v0

    :cond_36
    const-string v0, "Asia/Yerevan"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    const-string v0, "\u0415\u0440\u0435\u0432\u0430\u043d"

    return-object v0

    :cond_37
    const-string v0, "Asia/Dubai"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string v0, "\u0414\u0443\u0431\u0430\u0439"

    return-object v0

    :cond_38
    const-string v0, "Asia/Kabul"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    const-string v0, "\u041a\u0430\u0431\u0443\u043b"

    return-object v0

    :cond_39
    const-string v0, "Asia/Karachi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    const-string v0, "\u041a\u0430\u0440\u0430\u0447\u0438"

    return-object v0

    :cond_3a
    const-string v0, "Asia/Oral"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    const-string v0, "\u0423\u0440\u0430\u043b\u044c\u0441\u043a"

    return-object v0

    :cond_3b
    const-string v0, "Asia/Yekaterinburg"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    const-string v0, "\u0415\u043a\u0430\u0442\u0435\u0440\u0438\u043d\u0431\u0443\u0440\u0433"

    return-object v0

    :cond_3c
    const-string v0, "Asia/Calcutta"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    const-string v0, "\u041a\u0430\u043b\u044c\u043a\u0443\u0442\u0442\u0430"

    return-object v0

    :cond_3d
    const-string v0, "Asia/Colombo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    const-string v0, "\u041a\u043e\u043b\u043e\u043c\u0431\u043e"

    return-object v0

    :cond_3e
    const-string v0, "Asia/Katmandu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    const-string v0, "\u041a\u0430\u0442\u043c\u0430\u043d\u0434\u0443"

    return-object v0

    :cond_3f
    const-string v0, "Asia/Almaty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    const-string v0, "\u0410\u043b\u043c\u0430\u0442\u044b"

    return-object v0

    :cond_40
    const-string v0, "Asia/Rangoon"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    const-string v0, "\u042f\u043d\u0433\u043e\u043d"

    return-object v0

    :cond_41
    const-string v0, "Asia/Krasnoyarsk"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    const-string v0, "\u041a\u0440\u0430\u0441\u043d\u043e\u044f\u0440\u0441\u043a"

    return-object v0

    :cond_42
    const-string v0, "Asia/Bangkok"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    const-string v0, "\u0411\u0430\u043d\u0433\u043a\u043e\u043a"

    return-object v0

    :cond_43
    const-string v0, "Asia/Irkutsk"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_44

    const-string v0, "\u0418\u0440\u043a\u0443\u0442\u0441\u043a"

    return-object v0

    :cond_44
    const-string v0, "Asia/Kuala_Lumpur"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    const-string v0, "\u041a\u0443\u0430\u043b\u0430-\u041b\u0443\u043c\u043f\u0443\u0440"

    return-object v0

    :cond_45
    const-string v0, "Australia/Perth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    const-string v0, "\u041f\u0435\u0440\u0442"

    return-object v0

    :cond_46
    const-string v0, "Asia/Yakutsk"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    const-string v0, "\u042f\u043a\u0443\u0442\u0441\u043a"

    return-object v0

    :cond_47
    const-string v0, "Australia/Adelaide"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    const-string v0, "\u0410\u0434\u0435\u043b\u0430\u0438\u0434\u0430"

    return-object v0

    :cond_48
    const-string v0, "Australia/Darwin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    const-string v0, "\u0414\u0430\u0440\u0432\u0438\u043d"

    return-object v0

    :cond_49
    const-string v0, "Australia/Brisbane"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    const-string v0, "\u0411\u0440\u0438\u0441\u0431\u0435\u043d"

    return-object v0

    :cond_4a
    const-string v0, "Australia/Hobart"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    const-string v0, "\u0425\u043e\u0431\u0430\u0440\u0442"

    return-object v0

    :cond_4b
    const-string v0, "Australia/Sydney"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4c

    const-string v0, "\u0421\u0438\u0434\u043d\u0435\u0439"

    return-object v0

    :cond_4c
    const-string v0, "Asia/Vladivostok"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    const-string v0, "\u0412\u043b\u0430\u0434\u0438\u0432\u043e\u0441\u0442\u043e\u043a"

    return-object v0

    :cond_4d
    const-string v0, "Pacific/Guam"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4e

    const-string v0, "\u0413\u0443\u0430\u043c"

    return-object v0

    :cond_4e
    const-string v0, "Asia/Magadan"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    const-string v0, "\u041c\u0430\u0433\u0430\u0434\u0430\u043d"

    return-object v0

    :cond_4f
    const-string v0, "Pacific/Auckland"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50

    const-string v0, "\u041e\u043a\u043b\u0435\u043d\u0434"

    return-object v0

    :cond_50
    const-string v0, "Pacific/Fiji"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_51

    const-string v0, "\u0424\u0438\u0434\u0436\u0438"

    return-object v0

    :cond_51
    const-string v0, "Pacific/Tongatapu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    const-string v0, "\u041d\u0443\u043a\u0443\u0430\u043b\u043e\u0444\u0430"

    return-object v0

    :cond_52
    const/4 v0, 0x0

    return-object v0
.end method
