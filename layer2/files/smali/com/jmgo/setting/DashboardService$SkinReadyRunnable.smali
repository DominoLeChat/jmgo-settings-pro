.class final Lcom/jmgo/setting/DashboardService$SkinReadyRunnable;
.super Ljava/lang/Object;
.source "DashboardService.kt"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final service:Lcom/jmgo/setting/DashboardService;


# direct methods
.method public constructor <init>(Lcom/jmgo/setting/DashboardService;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/DashboardService$SkinReadyRunnable;->service:Lcom/jmgo/setting/DashboardService;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/DashboardService$SkinReadyRunnable;->service:Lcom/jmgo/setting/DashboardService;

    invoke-virtual {v0}, Lcom/jmgo/setting/DashboardService;->retryShowDashDialog()V

    return-void
.end method
