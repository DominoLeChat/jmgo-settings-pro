.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DLP_LUMINANCE_MODE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

.field public static final enum LUMINANCE_MODE_HIGH:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

.field public static final enum LUMINANCE_MODE_LOW:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

.field public static final enum LUMINANCE_MODE_MIDDLE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

.field public static final enum LUMINANCE_MODE_USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;


# instance fields
.field private index:I


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;
    .locals 4

    .line 1466
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->LUMINANCE_MODE_LOW:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->LUMINANCE_MODE_MIDDLE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->LUMINANCE_MODE_HIGH:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->LUMINANCE_MODE_USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    filled-new-array {v0, v1, v2, v3}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 1467
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    const-string v1, "LUMINANCE_MODE_LOW"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->LUMINANCE_MODE_LOW:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    .line 1468
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    const-string v1, "LUMINANCE_MODE_MIDDLE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->LUMINANCE_MODE_MIDDLE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    .line 1469
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    const-string v1, "LUMINANCE_MODE_HIGH"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->LUMINANCE_MODE_HIGH:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    .line 1470
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    const-string v1, "LUMINANCE_MODE_USER"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->LUMINANCE_MODE_USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    .line 1466
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 1474
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1472
    const/4 p1, 0x0

    iput p1, p0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->index:I

    .line 1475
    iput p3, p0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->index:I

    .line 1476
    return-void
.end method

.method public static valueOf(I)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;
    .locals 5
    .param p0, "index"    # I

    .line 1483
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1484
    .local v3, "c":Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;
    invoke-virtual {v3}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->getIndex()I

    move-result v4

    if-ne v4, p0, :cond_0

    .line 1485
    return-object v3

    .line 1483
    .end local v3    # "c":Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1488
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1466
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;
    .locals 1

    .line 1466
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;

    return-object v0
.end method


# virtual methods
.method public getIndex()I
    .locals 1

    .line 1479
    iget v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LUMINANCE_MODE;->index:I

    return v0
.end method
