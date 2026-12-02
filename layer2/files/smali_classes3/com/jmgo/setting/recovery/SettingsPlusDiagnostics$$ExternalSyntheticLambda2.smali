.class public final synthetic Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


# instance fields
.field public final synthetic f$0:Ljavax/net/ssl/HostnameVerifier;


# direct methods
.method public synthetic constructor <init>(Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics$$ExternalSyntheticLambda2;->f$0:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method


# virtual methods
.method public final verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics$$ExternalSyntheticLambda2;->f$0:Ljavax/net/ssl/HostnameVerifier;

    invoke-static {v0, p1, p2}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->lambda$upload$1(Ljavax/net/ssl/HostnameVerifier;Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result p1

    return p1
.end method
