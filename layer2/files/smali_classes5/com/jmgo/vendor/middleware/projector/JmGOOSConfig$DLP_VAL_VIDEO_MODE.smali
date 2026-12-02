.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DLP_VAL_VIDEO_MODE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

.field public static final enum VIDEO_MODEL_BRIGHT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

.field public static final enum VIDEO_MODEL_GAME:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

.field public static final enum VIDEO_MODEL_MOVIE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

.field public static final enum VIDEO_MODEL_PC:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

.field public static final enum VIDEO_MODEL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

.field public static final enum VIDEO_MODEL_USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;
    .locals 6

    .line 1381
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_BRIGHT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_PC:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_MOVIE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_GAME:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    sget-object v4, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    sget-object v5, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    filled-new-array/range {v0 .. v5}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1383
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    const-string v1, "VIDEO_MODEL_BRIGHT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_BRIGHT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    .line 1385
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    const-string v1, "VIDEO_MODEL_PC"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_PC:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    .line 1387
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    const-string v1, "VIDEO_MODEL_MOVIE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_MOVIE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    .line 1389
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    const-string v1, "VIDEO_MODEL_GAME"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_GAME:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    .line 1391
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    const-string v1, "VIDEO_MODEL_USER"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    .line 1393
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    const-string v1, "VIDEO_MODEL_TOTAL"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->VIDEO_MODEL_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    .line 1381
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1381
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1381
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;
    .locals 1

    .line 1381
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_VIDEO_MODE;

    return-object v0
.end method
