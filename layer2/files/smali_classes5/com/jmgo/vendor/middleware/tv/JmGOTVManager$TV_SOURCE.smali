.class public final enum Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;
.super Ljava/lang/Enum;
.source "JmGOTVManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/tv/JmGOTVManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TV_SOURCE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

.field public static final enum ATV:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

.field public static final enum AV:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

.field public static final enum DTV:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

.field public static final enum HDMI:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

.field public static final enum HDMI2:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

.field public static final enum STORAGE:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

.field public static final enum TOTAL:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

.field public static final enum VGA:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;


# direct methods
.method private static synthetic $values()[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;
    .locals 8

    .line 41
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->STORAGE:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    sget-object v1, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->HDMI:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    sget-object v2, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->AV:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    sget-object v3, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->VGA:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    sget-object v4, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->HDMI2:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    sget-object v5, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->DTV:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    sget-object v6, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->ATV:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    sget-object v7, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->TOTAL:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    filled-new-array/range {v0 .. v7}, [Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 42
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    const-string v1, "STORAGE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->STORAGE:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 43
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    const-string v1, "HDMI"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->HDMI:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 44
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    const-string v1, "AV"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->AV:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 45
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    const-string v1, "VGA"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->VGA:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 46
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    const-string v1, "HDMI2"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->HDMI2:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 47
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    const-string v1, "DTV"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->DTV:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 48
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    const-string v1, "ATV"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->ATV:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 49
    new-instance v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    const-string v1, "TOTAL"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->TOTAL:Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    .line 41
    invoke-static {}, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->$values()[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    move-result-object v0

    sput-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->$VALUES:[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 41
    const-class v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    return-object v0
.end method

.method public static values()[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;
    .locals 1

    .line 41
    sget-object v0, Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->$VALUES:[Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    invoke-virtual {v0}, [Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jmgo/vendor/middleware/tv/JmGOTVManager$TV_SOURCE;

    return-object v0
.end method
