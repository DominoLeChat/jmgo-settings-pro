.class public final Lcom/jmgo/setting/recovery/FineVolumeSteps;
.super Ljava/lang/Object;
.source "FineVolumeSteps.java"


# static fields
.field public static final COARSE:I = 0x4

.field public static final MAX:I = 0x64


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clamp(I)I
    .locals 1

    .line 14
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/16 v0, 0x64

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method public static failSafeNative(I)I
    .locals 0

    .line 31
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->clamp(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x4

    mul-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public static fromNative(I)I
    .locals 0

    .line 17
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->clamp(I)I

    move-result p0

    .line 18
    add-int/lit8 p0, p0, 0x2

    div-int/lit8 p0, p0, 0x4

    mul-int/lit8 p0, p0, 0x4

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->clamp(I)I

    move-result p0

    return p0
.end method

.method public static gainDb(I)F
    .locals 0

    .line 25
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->clamp(I)I

    move-result p0

    .line 26
    if-eqz p0, :cond_1

    rem-int/lit8 p0, p0, 0x4

    if-nez p0, :cond_0

    goto :goto_0

    .line 27
    :cond_0
    mul-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, -0x8

    int-to-float p0, p0

    return p0

    .line 26
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static minus(I)I
    .locals 0

    .line 34
    add-int/lit8 p0, p0, -0x1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->clamp(I)I

    move-result p0

    return p0
.end method

.method public static nativeFor(I)I
    .locals 1

    .line 21
    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->clamp(I)I

    move-result p0

    .line 22
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    add-int/lit8 p0, p0, 0x4

    add-int/lit8 p0, p0, -0x1

    div-int/lit8 p0, p0, 0x4

    mul-int/lit8 p0, p0, 0x4

    const/16 v0, 0x64

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    :goto_0
    return p0
.end method

.method public static plus(I)I
    .locals 0

    .line 33
    add-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/FineVolumeSteps;->clamp(I)I

    move-result p0

    return p0
.end method
