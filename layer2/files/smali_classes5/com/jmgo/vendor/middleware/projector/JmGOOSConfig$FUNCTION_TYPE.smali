.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FUNCTION_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

.field public static final enum CLEAR_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

.field public static final enum COMPRESS_ENCRYPT_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

.field public static final enum START_RECORD_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

.field public static final enum STOP_RECORD_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;
    .locals 4

    .line 1779
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->START_RECORD_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->STOP_RECORD_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->CLEAR_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->COMPRESS_ENCRYPT_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    filled-new-array {v0, v1, v2, v3}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1780
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    const-string v1, "START_RECORD_LOG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->START_RECORD_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    .line 1781
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    const-string v1, "STOP_RECORD_LOG"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->STOP_RECORD_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    .line 1782
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    const-string v1, "CLEAR_LOG"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->CLEAR_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    .line 1783
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    const-string v1, "COMPRESS_ENCRYPT_LOG"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->COMPRESS_ENCRYPT_LOG:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    .line 1779
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1779
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1779
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;
    .locals 1

    .line 1779
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$FUNCTION_TYPE;

    return-object v0
.end method
