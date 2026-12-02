.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DLP_VAL_AUTO_MOTOR_DOOR_STATUS"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

.field public static final enum AUTO_MOTOR_DOOR_CLOSE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

.field public static final enum AUTO_MOTOR_DOOR_CONROL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

.field public static final enum AUTO_MOTOR_DOOR_HALL_SWITCH_CLOSE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

.field public static final enum AUTO_MOTOR_DOOR_HALL_SWITCH_OPEN:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

.field public static final enum AUTO_MOTOR_DOOR_OPEN:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;
    .locals 5

    .line 1441
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_CLOSE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_OPEN:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_HALL_SWITCH_CLOSE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_HALL_SWITCH_OPEN:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    sget-object v4, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_CONROL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1443
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    const-string v1, "AUTO_MOTOR_DOOR_CLOSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_CLOSE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    .line 1445
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    const-string v1, "AUTO_MOTOR_DOOR_OPEN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_OPEN:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    .line 1447
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    const-string v1, "AUTO_MOTOR_DOOR_HALL_SWITCH_CLOSE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_HALL_SWITCH_CLOSE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    .line 1449
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    const-string v1, "AUTO_MOTOR_DOOR_HALL_SWITCH_OPEN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_HALL_SWITCH_OPEN:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    .line 1451
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    const-string v1, "AUTO_MOTOR_DOOR_CONROL_TOTAL"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->AUTO_MOTOR_DOOR_CONROL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    .line 1441
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1441
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1441
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;
    .locals 1

    .line 1441
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_AUTO_MOTOR_DOOR_STATUS;

    return-object v0
.end method
