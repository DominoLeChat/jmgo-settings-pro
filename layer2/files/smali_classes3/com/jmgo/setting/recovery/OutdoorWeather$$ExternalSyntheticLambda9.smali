.class public final synthetic Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:D

.field public final synthetic f$3:D

.field public final synthetic f$4:Landroid/widget/TextView;

.field public final synthetic f$5:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;DDLandroid/widget/TextView;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iput-wide p3, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$2:D

    iput-wide p5, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$3:D

    iput-object p7, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$4:Landroid/widget/TextView;

    iput-object p8, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$5:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iget-wide v2, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$2:D

    iget-wide v4, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$3:D

    iget-object v6, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$4:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda9;->f$5:Landroid/app/Dialog;

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Lcom/jmgo/setting/recovery/OutdoorWeather;->lambda$showSettings$7(Landroid/content/Context;Ljava/lang/String;DDLandroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
