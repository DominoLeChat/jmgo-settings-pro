.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TV_VAL_INPUTSOURCE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

.field public static final enum INPUTSOURCE_ATV:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

.field public static final enum INPUTSOURCE_AV:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

.field public static final enum INPUTSOURCE_DTV:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

.field public static final enum INPUTSOURCE_HDMI:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

.field public static final enum INPUTSOURCE_HDMI_2:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

.field public static final enum INPUTSOURCE_NONE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

.field public static final enum INPUTSOURCE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;
    .locals 7

    .line 1545
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_NONE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_HDMI:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_AV:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_HDMI_2:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    sget-object v4, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_DTV:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    sget-object v5, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_ATV:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    sget-object v6, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    filled-new-array/range {v0 .. v6}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1547
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    const-string v1, "INPUTSOURCE_NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_NONE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    .line 1549
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    const-string v1, "INPUTSOURCE_HDMI"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_HDMI:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    .line 1551
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    const-string v1, "INPUTSOURCE_AV"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_AV:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    .line 1554
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    const-string v1, "INPUTSOURCE_HDMI_2"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_HDMI_2:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    .line 1556
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    const-string v1, "INPUTSOURCE_DTV"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_DTV:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    .line 1558
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    const-string v1, "INPUTSOURCE_ATV"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_ATV:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    .line 1560
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    const-string v1, "INPUTSOURCE_TOTAL"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->INPUTSOURCE_TOTAL:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    .line 1545
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1545
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1545
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;
    .locals 1

    .line 1545
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_INPUTSOURCE;

    return-object v0
.end method
