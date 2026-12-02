.class Lcom/jmgo/setting/recovery/AirMouseIntegrated$2;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "AirMouseIntegrated.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/AirMouseIntegrated;->click()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 328
    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$2;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 330
    const-string p1, "JMGO_V68_AIRMOUSE"

    const-string v0, "CLICK_CANCELLED"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 329
    const-string p1, "JMGO_V68_AIRMOUSE"

    const-string v0, "CLICK_OK"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
