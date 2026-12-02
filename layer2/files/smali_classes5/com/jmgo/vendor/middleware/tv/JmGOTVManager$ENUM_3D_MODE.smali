.class public final enum Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;
.super Ljava/lang/Enum;
.source "JmGOTVManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ENUM_3D_MODE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

.field public static final enum AUTO:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

.field public static final enum NONE:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

.field public static final enum SIDE_BY_SIDE:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

.field public static final enum TOP_BUTTOM:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;
    .locals 4

    .line 52
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->NONE:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->SIDE_BY_SIDE:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    sget-object v2, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->TOP_BUTTOM:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    sget-object v3, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->AUTO:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    filled-new-array {v0, v1, v2, v3}, [Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 53
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->NONE:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    .line 54
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    const-string v1, "SIDE_BY_SIDE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->SIDE_BY_SIDE:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    .line 55
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    const-string v1, "TOP_BUTTOM"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->TOP_BUTTOM:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    .line 56
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    const-string v1, "AUTO"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->AUTO:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    .line 52
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->$values()[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 52
    const-class v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;
    .locals 1

    .line 52
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$ENUM_3D_MODE;

    return-object v0
.end method
