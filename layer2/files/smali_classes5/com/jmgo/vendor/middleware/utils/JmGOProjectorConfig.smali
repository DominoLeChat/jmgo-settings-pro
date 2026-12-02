.class public Lcom/jmgo/vendor/middleware/utils/JmGOProjectorConfig;
.super Ljava/lang/Object;
.source "JmGOProjectorConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/vendor/middleware/utils/JmGOProjectorConfig$DataConfig;
    }
.end annotation


# static fields
.field public static final DefaultBtNameBySn:Z

.field public static final HasActuator:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    const-string v0, "jmgo.actuator.support"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/jmgo/vendor/middleware/utils/JmGOProjectorConfig;->HasActuator:Z

    .line 18
    const-string v0, "jmgo.def_btname_bysn"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/jmgo/vendor/middleware/utils/JmGOProjectorConfig;->DefaultBtNameBySn:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
