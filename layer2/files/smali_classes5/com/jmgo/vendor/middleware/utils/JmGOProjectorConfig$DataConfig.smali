.class public Lcom/jmgo/vendor/middleware/utils/JmGOProjectorConfig$DataConfig;
.super Ljava/lang/Object;
.source "JmGOProjectorConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/vendor/middleware/utils/JmGOProjectorConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataConfig"
.end annotation


# static fields
.field public static final SN:Ljava/lang/String; = "/sys/class/dlpc_projector/sn_number"

.field public static final SYSTEMSN:Ljava/lang/String; = "systemSN"

.field public static final SYSTEMSN_DEFAULT_VAL:Ljava/lang/String; = "0123456789ABCDEF"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
