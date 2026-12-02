.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TV_VAL_PICTURE_MODE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_AUTO:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_DYNAMIC:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_GAME:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_NATURAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_PC:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_SOFT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_SPORTS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_STANDARD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

.field public static final enum PICTURE_MODE_VIVID:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;
    .locals 11

    .line 1597
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_DYNAMIC:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_STANDARD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_SOFT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v4, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_GAME:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v5, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_AUTO:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v6, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_PC:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v7, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_VIVID:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v8, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_NATURAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v9, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_SPORTS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    sget-object v10, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    filled-new-array/range {v0 .. v10}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1599
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_DYNAMIC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_DYNAMIC:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1601
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_STANDARD"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_STANDARD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1603
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_SOFT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_SOFT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1605
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_USER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_USER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1607
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_GAME"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_GAME:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1609
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_AUTO"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_AUTO:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1611
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_PC"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_PC:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1613
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_VIVID"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_VIVID:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1615
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_NATURAL"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_NATURAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1617
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_SPORTS"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_SPORTS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1619
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    const-string v1, "PICTURE_MODE_TOTAL"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->PICTURE_MODE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    .line 1597
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1597
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1597
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;
    .locals 1

    .line 1597
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_PICTURE_MODE;

    return-object v0
.end method
