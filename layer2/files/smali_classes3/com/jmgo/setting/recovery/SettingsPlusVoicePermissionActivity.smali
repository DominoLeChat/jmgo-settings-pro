.class public final Lcom/jmgo/setting/recovery/SettingsPlusVoicePermissionActivity;
.super Landroid/app/Activity;
.source "SettingsPlusVoicePermissionActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 11
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 12
    const-string p1, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/SettingsPlusVoicePermissionActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 13
    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->resumeVoiceAfterGrant()V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusVoicePermissionActivity;->finish()V

    return-void

    .line 15
    :cond_0
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x8d

    invoke-virtual {p0, p1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusVoicePermissionActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 16
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 18
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 19
    const/16 p2, 0x8d

    if-ne p1, p2, :cond_0

    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    .line 20
    invoke-static {}, Lcom/jmgo/setting/recovery/SettingsPlusKeyboardIme;->resumeVoiceAfterGrant()V

    .line 21
    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/SettingsPlusVoicePermissionActivity;->finish()V

    .line 22
    return-void
.end method
