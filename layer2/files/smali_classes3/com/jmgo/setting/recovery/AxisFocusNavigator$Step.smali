.class public final Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;
.super Ljava/lang/Object;
.source "AxisFocusNavigator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/AxisFocusNavigator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Step"
.end annotation


# instance fields
.field public final axis:I

.field public final index:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;->index:I

    iput p2, p0, Lcom/jmgo/setting/recovery/AxisFocusNavigator$Step;->axis:I

    return-void
.end method
