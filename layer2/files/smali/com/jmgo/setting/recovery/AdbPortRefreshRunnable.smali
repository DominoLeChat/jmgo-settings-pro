.class public final Lcom/jmgo/setting/recovery/AdbPortRefreshRunnable;
.super Ljava/lang/Object;
.source "AdbPortRefreshRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final item:Lcom/jmgo/setting/widget/ConfigItem;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/AdbPortRefreshRunnable;->item:Lcom/jmgo/setting/widget/ConfigItem;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AdbPortRefreshRunnable;->item:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/AdbWifiController;->updateTitle(Lcom/jmgo/setting/widget/ConfigItem;)V

    return-void
.end method
