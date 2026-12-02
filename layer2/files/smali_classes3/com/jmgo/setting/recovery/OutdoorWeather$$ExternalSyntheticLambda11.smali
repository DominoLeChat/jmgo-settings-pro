.class public final synthetic Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jmgo/setting/recovery/WeatherCityKeyboard$Accept;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda11;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda11;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final search(Ljava/lang/String;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda11;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda11;->f$1:Landroid/widget/TextView;

    invoke-static {v0, v1, p1}, Lcom/jmgo/setting/recovery/OutdoorWeather;->lambda$showSettings$5(Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
