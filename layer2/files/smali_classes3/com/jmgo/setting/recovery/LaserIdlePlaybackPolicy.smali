.class public final Lcom/jmgo/setting/recovery/LaserIdlePlaybackPolicy;
.super Ljava/lang/Object;
.source "LaserIdlePlaybackPolicy.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isActive(I)Z
    .locals 0

    .line 7
    packed-switch p0, :pswitch_data_0

    .line 17
    :pswitch_0
    const/4 p0, 0x0

    return p0

    .line 16
    :pswitch_1
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method
