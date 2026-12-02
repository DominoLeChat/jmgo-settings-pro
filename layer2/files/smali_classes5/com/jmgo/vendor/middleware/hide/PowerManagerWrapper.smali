.class public Lcom/jmgo/vendor/middleware/hide/PowerManagerWrapper;
.super Ljava/lang/Object;
.source "PowerManagerWrapper.java"


# static fields
.field public static final GO_TO_SLEEP_FLAG_NO_DOZE:I = 0x1

.field public static final GO_TO_SLEEP_REASON_POWER_BUTTON:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static goToSleep(Landroid/os/PowerManager;JII)V
    .locals 0

    .line 10
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/os/PowerManager;->goToSleep(JII)V

    .line 11
    return-void
.end method

.method public static reboot(Landroid/os/PowerManager;Ljava/lang/String;)V
    .locals 0

    .line 14
    invoke-virtual {p0, p1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    .line 15
    return-void
.end method

.method public static shutdown(Landroid/os/PowerManager;ZLjava/lang/String;Z)V
    .locals 0

    .line 18
    invoke-virtual {p0, p1, p2, p3}, Landroid/os/PowerManager;->shutdown(ZLjava/lang/String;Z)V

    .line 19
    return-void
.end method
