.class public final enum Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;
.super Ljava/lang/Enum;
.source "JmGOHwManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/hw/JmGOHwManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "IIOChanType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

.field public static final enum IIO_ILLUMINANCE:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

.field public static final enum IIO_PROXIMITY:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;
    .locals 2

    .line 666
    sget-object v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;->IIO_PROXIMITY:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    sget-object v1, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;->IIO_ILLUMINANCE:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    filled-new-array {v0, v1}, [Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 667
    new-instance v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    const-string v1, "IIO_PROXIMITY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;->IIO_PROXIMITY:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    .line 668
    new-instance v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    const-string v1, "IIO_ILLUMINANCE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;->IIO_ILLUMINANCE:Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    .line 666
    invoke-static {}, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;->$values()[Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;->$VALUES:[Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 666
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 666
    const-class v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;
    .locals 1

    .line 666
    sget-object v0, Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;->$VALUES:[Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/hw/JmGOHwManager$IIOChanType;

    return-object v0
.end method
