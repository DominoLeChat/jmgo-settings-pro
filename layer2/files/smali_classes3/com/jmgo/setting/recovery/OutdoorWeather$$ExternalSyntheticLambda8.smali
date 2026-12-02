.class public final synthetic Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:D

.field public final synthetic f$2:D

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/content/Context;

.field public final synthetic f$5:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;DDLjava/lang/String;Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$0:Ljava/lang/String;

    iput-wide p2, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$1:D

    iput-wide p4, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$2:D

    iput-object p6, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$3:Ljava/lang/String;

    iput-object p7, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$4:Landroid/content/Context;

    iput-object p8, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$5:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$0:Ljava/lang/String;

    iget-wide v1, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$1:D

    iget-wide v3, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$2:D

    iget-object v5, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$3:Ljava/lang/String;

    iget-object v6, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$4:Landroid/content/Context;

    iget-object v7, p0, Lcom/jmgo/setting/recovery/OutdoorWeather$$ExternalSyntheticLambda8;->f$5:Landroid/content/SharedPreferences;

    invoke-static/range {v0 .. v7}, Lcom/jmgo/setting/recovery/OutdoorWeather;->lambda$refresh$3(Ljava/lang/String;DDLjava/lang/String;Landroid/content/Context;Landroid/content/SharedPreferences;)V

    return-void
.end method
