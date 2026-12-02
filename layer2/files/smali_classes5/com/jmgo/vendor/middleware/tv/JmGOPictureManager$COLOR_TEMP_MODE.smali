.class public final enum Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;
.super Ljava/lang/Enum;
.source "JmGOPictureManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "COLOR_TEMP_MODE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

.field public static final enum COLOR_TEMP_COLD:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

.field public static final enum COLOR_TEMP_STANDARD:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

.field public static final enum COLOR_TEMP_USER:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

.field public static final enum COLOR_TEMP_WARM:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;
    .locals 4

    .line 99
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->COLOR_TEMP_USER:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->COLOR_TEMP_WARM:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    sget-object v2, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->COLOR_TEMP_STANDARD:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    sget-object v3, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->COLOR_TEMP_COLD:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    filled-new-array {v0, v1, v2, v3}, [Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 101
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    const-string v1, "COLOR_TEMP_USER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->COLOR_TEMP_USER:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    .line 103
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    const-string v1, "COLOR_TEMP_WARM"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->COLOR_TEMP_WARM:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    .line 105
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    const-string v1, "COLOR_TEMP_STANDARD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->COLOR_TEMP_STANDARD:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    .line 107
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    const-string v1, "COLOR_TEMP_COLD"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->COLOR_TEMP_COLD:Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    .line 99
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->$values()[Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 99
    const-class v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;
    .locals 1

    .line 99
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->$VALUES:[Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/tv/JmGOPictureManager$COLOR_TEMP_MODE;

    return-object v0
.end method
