.class final Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;
.super Ljava/lang/Object;
.source "PickerKeyGate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/PickerKeyGate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Stamp"
.end annotation


# instance fields
.field final device:I

.field final down:J

.field final event:J

.field final key:I

.field final seenAt:J

.field final source:I


# direct methods
.method constructor <init>(IIIJJJ)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->key:I

    iput p2, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->device:I

    iput p3, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->source:I

    .line 20
    iput-wide p4, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->down:J

    iput-wide p6, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->event:J

    iput-wide p8, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->seenAt:J

    .line 21
    return-void
.end method


# virtual methods
.method same(IIIJJ)Z
    .locals 1

    .line 23
    iget v0, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->key:I

    if-ne v0, p1, :cond_0

    iget p1, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->device:I

    if-ne p1, p2, :cond_0

    iget p1, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->source:I

    if-ne p1, p3, :cond_0

    iget-wide p1, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->down:J

    cmp-long p1, p1, p4

    if-nez p1, :cond_0

    iget-wide p1, p0, Lcom/jmgo/setting/recovery/PickerKeyGate$Stamp;->event:J

    cmp-long p1, p1, p6

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
