.class public final synthetic Lcom/jmgo/setting/data/video/brightness/ColorBean$WhenMappings;
.super Ljava/lang/Object;
.source "ColorData.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/data/video/brightness/ColorBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->values()[Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->COOL:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1

    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->NATURE:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1

    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->WARM:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1

    sget-object v1, Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;->USER:Lcom/jmgo/systemlibrary/tv/ApiPictureManager$SYSTEM_COLOR_TEMPERATURE_MODE;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1

    sput-object v0, Lcom/jmgo/setting/data/video/brightness/ColorBean$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
