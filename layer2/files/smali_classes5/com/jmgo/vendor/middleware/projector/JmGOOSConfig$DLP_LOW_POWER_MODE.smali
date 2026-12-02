.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DLP_LOW_POWER_MODE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

.field public static final enum LOW_POWER_LOW:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

.field public static final enum LOW_POWER_NORMAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

.field public static final enum LOW_POWER_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;
    .locals 3

    .line 1405
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->LOW_POWER_NORMAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->LOW_POWER_LOW:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->LOW_POWER_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    filled-new-array {v0, v1, v2}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1407
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    const-string v1, "LOW_POWER_NORMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->LOW_POWER_NORMAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    .line 1409
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    const-string v1, "LOW_POWER_LOW"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->LOW_POWER_LOW:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    .line 1411
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    const-string v1, "LOW_POWER_TOTAL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->LOW_POWER_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    .line 1405
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1405
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1405
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;
    .locals 1

    .line 1405
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_LOW_POWER_MODE;

    return-object v0
.end method
