.class public final enum Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;
.super Ljava/lang/Enum;
.source "JmGOOSConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EXCEPTION_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum BT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum EYE_PROTECT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum FOCUS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum KEYSTONE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum MEDIA_PLAYER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum OS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum OTHER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum POWER_ON_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum SYSTEM:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

.field public static final enum WIFI:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;
    .locals 10

    .line 1765
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->POWER_ON_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    sget-object v1, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->WIFI:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    sget-object v2, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->BT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    sget-object v3, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->KEYSTONE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    sget-object v4, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->FOCUS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    sget-object v5, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->EYE_PROTECT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    sget-object v6, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->MEDIA_PLAYER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    sget-object v7, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->SYSTEM:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    sget-object v8, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->OS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    sget-object v9, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->OTHER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    filled-new-array/range {v0 .. v9}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1766
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "POWER_ON_OFF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->POWER_ON_OFF:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1767
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "WIFI"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->WIFI:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1768
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "BT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->BT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1769
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "KEYSTONE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->KEYSTONE:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1770
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "FOCUS"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->FOCUS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1771
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "EYE_PROTECT"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->EYE_PROTECT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1772
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "MEDIA_PLAYER"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->MEDIA_PLAYER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1773
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "SYSTEM"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->SYSTEM:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1774
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "OS"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->OS:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1775
    new-instance v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    const-string v1, "OTHER"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->OTHER:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    .line 1765
    invoke-static {}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->$values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1765
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1765
    const-class v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;
    .locals 1

    .line 1765
    sget-object v0, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->$VALUES:[Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$EXCEPTION_TYPE;

    return-object v0
.end method
