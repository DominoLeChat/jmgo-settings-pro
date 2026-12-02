.class final Lcom/jmgo/setting/recovery/SettingsButtonLongPressRunnable;
.super Ljava/lang/Object;
.source "SettingsButtonLongPressRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final service:Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsButtonLongPressRunnable;->service:Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsButtonLongPressRunnable;->service:Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;

    invoke-virtual {v0}, Lcom/jmgo/setting/recovery/SettingsButtonAccessibilityService;->handleLong605Threshold()V

    return-void
.end method
