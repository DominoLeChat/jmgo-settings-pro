.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TV_VAL_SELF_3D_ADAPTIVE_DETECT"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

.field public static final enum ADAPTIVE_DETECT_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

.field public static final enum ADAPTIVE_DETECT_REALTIME:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

.field public static final enum ADAPTIVE_DETECT_RIGHT_NOW:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

.field public static final enum ADAPTIVE_DETECT_WHEN_SOURCE_CHANGE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;
    .locals 4

    .line 1656
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->ADAPTIVE_DETECT_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->ADAPTIVE_DETECT_RIGHT_NOW:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->ADAPTIVE_DETECT_WHEN_SOURCE_CHANGE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->ADAPTIVE_DETECT_REALTIME:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    filled-new-array {v0, v1, v2, v3}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1660
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    const-string v1, "ADAPTIVE_DETECT_OFF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->ADAPTIVE_DETECT_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    .line 1664
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    const-string v1, "ADAPTIVE_DETECT_RIGHT_NOW"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->ADAPTIVE_DETECT_RIGHT_NOW:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    .line 1668
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    const-string v1, "ADAPTIVE_DETECT_WHEN_SOURCE_CHANGE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->ADAPTIVE_DETECT_WHEN_SOURCE_CHANGE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    .line 1672
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    const-string v1, "ADAPTIVE_DETECT_REALTIME"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->ADAPTIVE_DETECT_REALTIME:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    .line 1656
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1656
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1656
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;
    .locals 1

    .line 1656
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$TV_VAL_SELF_3D_ADAPTIVE_DETECT;

    return-object v0
.end method
