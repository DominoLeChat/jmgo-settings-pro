.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "JMGOLOGD_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

.field public static final enum DEVELOP:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

.field public static final enum USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;
    .locals 2

    .line 1759
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;->DEVELOP:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;->USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    filled-new-array {v0, v1}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1760
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    const-string v1, "DEVELOP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;->DEVELOP:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    .line 1761
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    const-string v1, "USER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;->USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    .line 1759
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1759
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1759
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;
    .locals 1

    .line 1759
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$JMGOLOGD_TYPE;

    return-object v0
.end method
