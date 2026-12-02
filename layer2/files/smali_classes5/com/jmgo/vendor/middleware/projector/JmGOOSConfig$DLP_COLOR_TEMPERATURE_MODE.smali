.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DLP_COLOR_TEMPERATURE_MODE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

.field public static final enum COLOR_TEMPERATURE_CODE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

.field public static final enum COLOR_TEMPERATURE_HOT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

.field public static final enum COLOR_TEMPERATURE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;
    .locals 3

    .line 1396
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->COLOR_TEMPERATURE_CODE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->COLOR_TEMPERATURE_HOT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->COLOR_TEMPERATURE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    filled-new-array {v0, v1, v2}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1398
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    const-string v1, "COLOR_TEMPERATURE_CODE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->COLOR_TEMPERATURE_CODE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    .line 1400
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    const-string v1, "COLOR_TEMPERATURE_HOT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->COLOR_TEMPERATURE_HOT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    .line 1402
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    const-string v1, "COLOR_TEMPERATURE_TOTAL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->COLOR_TEMPERATURE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    .line 1396
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1396
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1396
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;
    .locals 1

    .line 1396
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_COLOR_TEMPERATURE_MODE;

    return-object v0
.end method
