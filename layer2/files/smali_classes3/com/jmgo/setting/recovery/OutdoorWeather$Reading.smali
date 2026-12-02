.class final Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;
.super Ljava/lang/Object;
.source "OutdoorWeather.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/OutdoorWeather;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Reading"
.end annotation


# instance fields
.field final condition:I

.field final temperature:D


# direct methods
.method constructor <init>(DI)V
    .locals 0

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;->temperature:D

    iput p3, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$Reading;->condition:I

    return-void
.end method
