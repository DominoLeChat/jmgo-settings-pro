.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DLP_VAL_PROJECTION_MODEL"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

.field public static final enum PROJECTION_MODEL_FRONT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

.field public static final enum PROJECTION_MODEL_FRONT_CEILING:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

.field public static final enum PROJECTION_MODEL_REAR:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

.field public static final enum PROJECTION_MODEL_REAR_CEILING:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

.field public static final enum PROJECTION_MODEL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;
    .locals 5

    .line 1367
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_FRONT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_REAR:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_FRONT_CEILING:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_REAR_CEILING:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    sget-object v4, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1369
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    const-string v1, "PROJECTION_MODEL_FRONT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_FRONT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    .line 1371
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    const-string v1, "PROJECTION_MODEL_REAR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_REAR:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    .line 1373
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    const-string v1, "PROJECTION_MODEL_FRONT_CEILING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_FRONT_CEILING:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    .line 1375
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    const-string v1, "PROJECTION_MODEL_REAR_CEILING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_REAR_CEILING:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    .line 1377
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    const-string v1, "PROJECTION_MODEL_TOTAL"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    .line 1367
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1367
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1367
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;
    .locals 1

    .line 1367
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    return-object v0
.end method
