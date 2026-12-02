.class public interface abstract Lcom/jmgo/vendor/middleware/lowlevel/IJmGOTvFactoryLowLevel;
.super Ljava/lang/Object;
.source "IJmGOTvFactoryLowLevel.java"


# static fields
.field public static final ID_JMGO_CUST_GET_GAMMA:I = 0x1001

.field public static final ID_JMGO_CUST_SET_GAMMA:I = 0x1000

.field public static final ID_JMGO_CUST_SET_UIPQ:I = 0x1002


# virtual methods
.method public abstract getFaWbRGBGain(II)Lcom/jmgo/vendor/middleware/tv/ColorTempData;
.end method

.method public abstract getInt(I)I
.end method

.method public abstract getSarAdcLevel(I)I
.end method

.method public abstract getSpdifOutMode()I
.end method

.method public abstract setFaWbRGBGain(IIIII)Z
.end method

.method public abstract setInt(II)I
.end method

.method public abstract setSpdifOutMode(I)Z
.end method
