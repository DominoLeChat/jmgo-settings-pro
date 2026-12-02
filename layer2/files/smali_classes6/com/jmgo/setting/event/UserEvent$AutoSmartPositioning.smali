.class public final Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;
.super Lcom/jmgo/setting/event/UserEvent;
.source "UserEvent.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/event/UserEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AutoSmartPositioning"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0003"
    }
    d2 = {
        "Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;",
        "Lcom/jmgo/setting/event/UserEvent;",
        "()V",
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


# static fields
.field public static final INSTANCE:Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;

    invoke-direct {v0}, Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;-><init>()V

    sput-object v0, Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;->INSTANCE:Lcom/jmgo/setting/event/UserEvent$AutoSmartPositioning;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    const/16 v0, 0x4e5c

    const-string v1, "auto_smart_positioning"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/jmgo/setting/event/UserEvent;-><init>(ILjava/lang/String;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method
