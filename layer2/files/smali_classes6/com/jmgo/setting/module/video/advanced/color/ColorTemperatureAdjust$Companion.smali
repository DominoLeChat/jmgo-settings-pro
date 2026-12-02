.class public final Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;
.super Ljava/lang/Object;
.source "ColorTemperatureAdjust.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0005\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\t\"\u0004\u0008\n\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;",
        "",
        "()V",
        "TYPE_GAIN_BLUE",
        "",
        "TYPE_GAIN_GREEN",
        "TYPE_GAIN_RED",
        "isResetting",
        "",
        "()Z",
        "setResetting",
        "(Z)V",
        "option",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final isResetting()Z
    .locals 1

    invoke-static {}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->access$isResetting$cp()Z

    move-result v0

    return v0
.end method

.method public final setResetting(Z)V
    .locals 0

    invoke-static {p1}, Lcom/jmgo/setting/module/video/advanced/color/ColorTemperatureAdjust;->access$setResetting$cp(Z)V

    return-void
.end method
