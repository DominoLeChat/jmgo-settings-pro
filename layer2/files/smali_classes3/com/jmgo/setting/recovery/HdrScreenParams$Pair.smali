.class public final Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;
.super Ljava/lang/Object;
.source "HdrScreenParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/HdrScreenParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pair"
.end annotation


# instance fields
.field public final gain:I

.field public final size:I


# direct methods
.method private constructor <init>(II)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->size:I

    iput p2, p0, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->gain:I

    return-void
.end method

.method synthetic constructor <init>(IILcom/jmgo/setting/recovery/HdrScreenParams$1;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;-><init>(II)V

    return-void
.end method


# virtual methods
.method public wire()Ljava/lang/String;
    .locals 2

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->size:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/setting/recovery/HdrScreenParams$Pair;->gain:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
