.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DLP_VAL_DLP_CONTROL_STATUS"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

.field public static final enum DLP_CONTROL_LAMP_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

.field public static final enum DLP_CONTROL_LAMP_ON:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

.field public static final enum DLP_CONTROL_NONE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

.field public static final enum DLP_CONTROL_POWER_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

.field public static final enum DLP_CONTROL_POWER_ON:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

.field public static final enum DLP_CONTROL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;
    .locals 6

    .line 1428
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_NONE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_POWER_ON:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_POWER_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_LAMP_ON:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    sget-object v4, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_LAMP_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    sget-object v5, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    filled-new-array/range {v0 .. v5}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1430
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    const-string v1, "DLP_CONTROL_NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_NONE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    .line 1432
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    const-string v1, "DLP_CONTROL_POWER_ON"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_POWER_ON:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    .line 1433
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    const-string v1, "DLP_CONTROL_POWER_OFF"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_POWER_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    .line 1435
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    const-string v1, "DLP_CONTROL_LAMP_ON"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_LAMP_ON:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    .line 1436
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    const-string v1, "DLP_CONTROL_LAMP_OFF"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_LAMP_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    .line 1438
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    const-string v1, "DLP_CONTROL_TOTAL"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->DLP_CONTROL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    .line 1428
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1428
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1428
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;
    .locals 1

    .line 1428
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_DLP_CONTROL_STATUS;

    return-object v0
.end method
