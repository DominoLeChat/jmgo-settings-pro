.class public final synthetic Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/accessibilityservice/AccessibilityService;


# direct methods
.method public synthetic constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda3;->f$0:Landroid/accessibilityservice/AccessibilityService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RecentAppsOverlay$$ExternalSyntheticLambda3;->f$0:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RecentAppsOverlay;->lambda$connected$0(Landroid/accessibilityservice/AccessibilityService;)V

    return-void
.end method
