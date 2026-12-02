.class final Lcom/jmgo/setting/recovery/GyroCalibration;
.super Ljava/lang/Object;
.source "GyroCalibration.java"


# static fields
.field static final PREF:Ljava/lang/String; = "jmgo_gyro_calibration_v2"


# instance fields
.field final bias:[F

.field final cross:F

.field final right:[F

.field final up:[F


# direct methods
.method constructor <init>([F[F[F)V
    .locals 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const/4 v0, 0x3

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->bias:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->right:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->up:[F

    .line 12
    iget-object v1, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->bias:[F

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 13
    iget-object p1, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->right:[F

    invoke-static {p2, v2, p1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 14
    iget-object p1, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->up:[F

    invoke-static {p3, v2, p1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 15
    iget-object p1, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->right:[F

    iget-object p2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->up:[F

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/GyroCalibration;->dot([F[F)F

    move-result p1

    iput p1, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->cross:F

    .line 16
    return-void
.end method

.method static dot([F[F)F
    .locals 3

    .line 17
    const/4 v0, 0x0

    aget v1, p0, v0

    aget v0, p1, v0

    mul-float/2addr v1, v0

    const/4 v0, 0x1

    aget v2, p0, v0

    aget v0, p1, v0

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    const/4 v0, 0x2

    aget p0, p0, v0

    aget p1, p1, v0

    mul-float/2addr p0, p1

    add-float/2addr v1, p0

    return v1
.end method

.method static fit([F[F[F)Lcom/jmgo/setting/recovery/GyroCalibration;
    .locals 3

    .line 21
    invoke-static {p1}, Lcom/jmgo/setting/recovery/GyroCalibration;->norm([F)F

    move-result v0

    const/high16 v1, 0x42f00000    # 120.0f

    cmpg-float v0, v0, v1

    const/4 v2, 0x0

    if-ltz v0, :cond_2

    invoke-static {p2}, Lcom/jmgo/setting/recovery/GyroCalibration;->norm([F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    goto :goto_0

    .line 22
    :cond_0
    invoke-static {p1}, Lcom/jmgo/setting/recovery/GyroCalibration;->unit([F)[F

    move-result-object p1

    invoke-static {p2}, Lcom/jmgo/setting/recovery/GyroCalibration;->unit([F)[F

    move-result-object p2

    .line 23
    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/GyroCalibration;->dot([F[F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3f3851ec    # 0.72f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    return-object v2

    .line 24
    :cond_1
    new-instance v0, Lcom/jmgo/setting/recovery/GyroCalibration;

    invoke-direct {v0, p0, p1, p2}, Lcom/jmgo/setting/recovery/GyroCalibration;-><init>([F[F[F)V

    return-object v0

    .line 21
    :cond_2
    :goto_0
    return-object v2
.end method

.method static load(Landroid/content/Context;)Lcom/jmgo/setting/recovery/GyroCalibration;
    .locals 8

    .line 36
    const-string v0, "jmgo_gyro_calibration_v2"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 37
    const-string v0, "valid"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x3

    if-nez v0, :cond_0

    .line 40
    const-string p0, "JMGO_V68_AIRMOUSE"

    const-string v0, "USING_MIGRATION_SEED_FROM_V12"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    new-instance p0, Lcom/jmgo/setting/recovery/GyroCalibration;

    new-array v0, v2, [F

    fill-array-data v0, :array_0

    new-array v1, v2, [F

    fill-array-data v1, :array_1

    new-array v2, v2, [F

    fill-array-data v2, :array_2

    invoke-direct {p0, v0, v1, v2}, Lcom/jmgo/setting/recovery/GyroCalibration;-><init>([F[F[F)V

    return-object p0

    .line 45
    :cond_0
    new-array v0, v2, [F

    new-array v3, v2, [F

    new-array v4, v2, [F

    .line 46
    nop

    :goto_0
    if-ge v1, v2, :cond_1

    .line 47
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "b"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-interface {p0, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    aput v5, v0, v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "r"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    aput v5, v3, v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "u"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    aput v5, v4, v1

    .line 46
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 49
    :cond_1
    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/GyroCalibration;->dot([F[F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v1, 0x3f3851ec    # 0.72f

    cmpl-float p0, p0, v1

    if-gtz p0, :cond_3

    invoke-static {v3}, Lcom/jmgo/setting/recovery/GyroCalibration;->norm([F)F

    move-result p0

    const v1, 0x3f666666    # 0.9f

    cmpg-float p0, p0, v1

    if-ltz p0, :cond_3

    invoke-static {v4}, Lcom/jmgo/setting/recovery/GyroCalibration;->norm([F)F

    move-result p0

    cmpg-float p0, p0, v1

    if-gez p0, :cond_2

    goto :goto_1

    .line 50
    :cond_2
    new-instance p0, Lcom/jmgo/setting/recovery/GyroCalibration;

    invoke-direct {p0, v0, v3, v4}, Lcom/jmgo/setting/recovery/GyroCalibration;-><init>([F[F[F)V

    return-object p0

    .line 49
    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0

    nop

    :array_0
    .array-data 4
        -0x3ff6db6e
        -0x3f75f15f
        -0x3ee5b6db
    .end array-data

    :array_1
    .array-data 4
        -0x43623eb6
        0x3ccfcace
        0x3f7fdec3
    .end array-data

    :array_2
    .array-data 4
        -0x40879b5c
        -0x4211a091
        0x3e59383d
    .end array-data
.end method

.method static norm([F)F
    .locals 2

    .line 18
    invoke-static {p0, p0}, Lcom/jmgo/setting/recovery/GyroCalibration;->dot([F[F)F

    move-result p0

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method static reset(Landroid/content/Context;)V
    .locals 2

    .line 57
    const-string v0, "jmgo_gyro_calibration_v2"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static unit([F)[F
    .locals 6

    .line 19
    invoke-static {p0}, Lcom/jmgo/setting/recovery/GyroCalibration;->norm([F)F

    move-result v0

    const/4 v1, 0x0

    aget v2, p0, v1

    div-float/2addr v2, v0

    const/4 v3, 0x1

    aget v4, p0, v3

    div-float/2addr v4, v0

    const/4 v5, 0x2

    aget p0, p0, v5

    div-float/2addr p0, v0

    const/4 v0, 0x3

    new-array v0, v0, [F

    aput v2, v0, v1

    aput v4, v0, v3

    aput p0, v0, v5

    return-object v0
.end method


# virtual methods
.method project(FFF)[F
    .locals 2

    .line 33
    iget-object v0, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->bias:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->bias:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    sub-float/2addr p2, v0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->bias:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    sub-float/2addr p3, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/GyroCalibration;->projectWithBias(FFF)[F

    move-result-object p1

    return-object p1
.end method

.method projectWithBias(FFF)[F
    .locals 5

    .line 27
    iget-object v0, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->right:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    mul-float/2addr v0, p1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->right:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->right:[F

    const/4 v4, 0x2

    aget v2, v2, v4

    mul-float/2addr v2, p3

    add-float/2addr v0, v2

    .line 28
    iget-object v2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->up:[F

    aget v2, v2, v1

    mul-float/2addr p1, v2

    iget-object v2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->up:[F

    aget v2, v2, v3

    mul-float/2addr p2, v2

    add-float/2addr p1, p2

    iget-object p2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->up:[F

    aget p2, p2, v4

    mul-float/2addr p3, p2

    add-float/2addr p1, p3

    .line 29
    iget p2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->cross:F

    iget p3, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->cross:F

    mul-float/2addr p2, p3

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float/2addr p3, p2

    .line 30
    iget p2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->cross:F

    mul-float/2addr p2, p1

    sub-float p2, v0, p2

    div-float/2addr p2, p3

    iget v2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->cross:F

    mul-float/2addr v2, v0

    sub-float/2addr p1, v2

    neg-float p1, p1

    div-float/2addr p1, p3

    new-array p3, v4, [F

    aput p2, p3, v1

    aput p1, p3, v3

    return-object p3
.end method

.method save(Landroid/content/Context;)V
    .locals 3

    .line 53
    const-string v0, "jmgo_gyro_calibration_v2"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 54
    nop

    :goto_0
    const/4 v0, 0x3

    if-ge v1, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "b"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->bias:[F

    aget v2, v2, v1

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "r"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->right:[F

    aget v2, v2, v1

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "u"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/jmgo/setting/recovery/GyroCalibration;->up:[F

    aget v2, v2, v1

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 55
    :cond_0
    const-string v0, "valid"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 56
    return-void
.end method
