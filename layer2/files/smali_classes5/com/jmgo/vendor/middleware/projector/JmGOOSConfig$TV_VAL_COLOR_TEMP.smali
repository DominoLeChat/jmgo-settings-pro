.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TV_VAL_COLOR_TEMP"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

.field public static final enum COLOR_TEMP_COLD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

.field public static final enum COLOR_TEMP_STANDARD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

.field public static final enum COLOR_TEMP_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

.field public static final enum COLOR_TEMP_USER1:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

.field public static final enum COLOR_TEMP_USER2:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

.field public static final enum COLOR_TEMP_WARM:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;
    .locals 6

    .line 1622
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_COLD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_STANDARD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_WARM:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_USER1:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    sget-object v4, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_USER2:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    sget-object v5, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    filled-new-array/range {v0 .. v5}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1624
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    const-string v1, "COLOR_TEMP_COLD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_COLD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    .line 1626
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    const-string v1, "COLOR_TEMP_STANDARD"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_STANDARD:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    .line 1628
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    const-string v1, "COLOR_TEMP_WARM"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_WARM:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    .line 1630
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    const-string v1, "COLOR_TEMP_USER1"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_USER1:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    .line 1632
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    const-string v1, "COLOR_TEMP_USER2"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_USER2:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    .line 1634
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    const-string v1, "COLOR_TEMP_TOTAL"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->COLOR_TEMP_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    .line 1622
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1622
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1622
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;
    .locals 1

    .line 1622
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_COLOR_TEMP;

    return-object v0
.end method
