.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DEV_VAL_AUTO_MOTOR_CMD"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

.field public static final enum MOTOR_ATUO_CALIB:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

.field public static final enum MOTOR_ATUO_STARTUP:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

.field public static final enum MOTOR_ATUO_STATUS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

.field public static final enum MOTOR_AUTO_FORWARD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

.field public static final enum MOTOR_AUTO_REVERSE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

.field public static final enum MOTOR_AUTO_START:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

.field public static final enum MOTOR_AUTO_STOP:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

.field public static final enum MOTOR_TYPE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;


# instance fields
.field private value:I


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;
    .locals 8

    .line 1696
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_AUTO_START:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_AUTO_STOP:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_AUTO_FORWARD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_AUTO_REVERSE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    sget-object v4, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_ATUO_CALIB:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    sget-object v5, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_ATUO_STARTUP:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    sget-object v6, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_ATUO_STATUS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    sget-object v7, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_TYPE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    filled-new-array/range {v0 .. v7}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 1697
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    const-string v1, "MOTOR_AUTO_START"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_AUTO_START:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    .line 1698
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    const-string v1, "MOTOR_AUTO_STOP"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_AUTO_STOP:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    .line 1699
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    const-string v1, "MOTOR_AUTO_FORWARD"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_AUTO_FORWARD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    .line 1700
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    const-string v1, "MOTOR_AUTO_REVERSE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_AUTO_REVERSE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    .line 1701
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    const-string v1, "MOTOR_ATUO_CALIB"

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_ATUO_CALIB:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    .line 1702
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    const-string v1, "MOTOR_ATUO_STARTUP"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v3, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_ATUO_STARTUP:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    .line 1703
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    const-string v1, "MOTOR_ATUO_STATUS"

    const/4 v3, 0x7

    invoke-direct {v0, v1, v2, v3}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_ATUO_STATUS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    .line 1704
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    const-string v1, "MOTOR_TYPE_TOTAL"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v3, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->MOTOR_TYPE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    .line 1696
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "value"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 1707
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1705
    const/4 p1, 0x0

    iput p1, p0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->value:I

    .line 1708
    iput p3, p0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->value:I

    .line 1709
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1696
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;
    .locals 1

    .line 1696
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    .line 1712
    iget v0, p0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DEV_VAL_AUTO_MOTOR_CMD;->value:I

    return v0
.end method
