.class public final Lcom/jmgo/setting/data/audio/AudioModeBean;
.super Ljava/lang/Object;
.source "AudioModeLivedata.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/data/audio/AudioModeBean$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u000c\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0005\u001a\u00020\u0006H\u0002R&\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR&\u0010\u000c\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\t\"\u0004\u0008\u000e\u0010\u000bR&\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\t\"\u0004\u0008\u0011\u0010\u000bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/jmgo/setting/data/audio/AudioModeBean;",
        "",
        "soundManager",
        "Lcom/jmgo/systemlibrary/tv/ApiSoundManager;",
        "(Lcom/jmgo/systemlibrary/tv/ApiSoundManager;)V",
        "value",
        "",
        "audioDE",
        "getAudioDE",
        "()I",
        "setAudioDE",
        "(I)V",
        "audioMode",
        "getAudioMode",
        "setAudioMode",
        "dtsVirtualX",
        "getDtsVirtualX",
        "setDtsVirtualX",
        "sendUserData",
        "",
        "Companion",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/jmgo/setting/data/audio/AudioModeBean$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final GET_ID_VIRTUAL_X_DTS:I = 0x432

.field public static final SET_ID_VIRTUAL_X_DTS:I = 0x4a


# instance fields
.field private audioDE:I

.field private audioMode:I

.field private dtsVirtualX:I

.field private final soundManager:Lcom/jmgo/systemlibrary/tv/ApiSoundManager;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/data/audio/AudioModeBean$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/data/audio/AudioModeBean$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/data/audio/AudioModeBean;->Companion:Lcom/jmgo/setting/data/audio/AudioModeBean$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/jmgo/systemlibrary/tv/ApiSoundManager;)V
    .locals 1
    .param p1    # Lcom/jmgo/systemlibrary/tv/ApiSoundManager;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "soundManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->soundManager:Lcom/jmgo/systemlibrary/tv/ApiSoundManager;

    return-void
.end method

.method private final sendUserData(I)V
    .locals 5

    const-string v0, "standard"

    const/4 v1, 0x2

    if-eqz p1, :cond_4

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    if-eq p1, v1, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const/4 v2, 0x4

    if-eq p1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "mode_user"

    goto :goto_0

    :cond_1
    const-string v0, "mode_sports"

    goto :goto_0

    :cond_2
    const-string v0, "mode_cinema"

    goto :goto_0

    :cond_3
    const-string v0, "mode_music"

    .line 1
    :cond_4
    :goto_0
    new-instance v2, Lcom/jmgo/userevent/JGUserEventData;

    invoke-direct {v2}, Lcom/jmgo/userevent/JGUserEventData;-><init>()V

    const/16 v3, 0x3b

    .line 2
    iput v3, v2, Lcom/jmgo/userevent/JGUserEventData;->eventCode:I

    const-string v3, "Sound_mode"

    .line 3
    iput-object v3, v2, Lcom/jmgo/userevent/JGUserEventData;->eventName:Ljava/lang/String;

    .line 4
    iput-object v0, v2, Lcom/jmgo/userevent/JGUserEventData;->vstr1:Ljava/lang/String;

    int-to-long v3, p1

    .line 5
    iput-wide v3, v2, Lcom/jmgo/userevent/JGUserEventData;->vint1:J

    .line 6
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseAudioMode()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v3, 0x0

    const-string v4, "enhancedsound"

    invoke-static {p1, v4, v0, v1, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "dtsVx"

    .line 7
    iput-object p1, v2, Lcom/jmgo/userevent/JGUserEventData;->vstr2:Ljava/lang/String;

    .line 8
    invoke-virtual {p0}, Lcom/jmgo/setting/data/audio/AudioModeBean;->getDtsVirtualX()I

    move-result p1

    int-to-long v0, p1

    iput-wide v0, v2, Lcom/jmgo/userevent/JGUserEventData;->vint2:J

    .line 9
    :cond_5
    invoke-static {}, Lcom/jmgo/userevent/JGUserEventMessager;->getInstance()Lcom/jmgo/userevent/JGUserEventMessager;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/jmgo/userevent/JGUserEventMessager;->send(Lcom/jmgo/userevent/JGUserEventData;)Z

    .line 10
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "sound_mode="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, v2, Lcom/jmgo/userevent/JGUserEventData;->vint1:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ",sound_mode_name="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v2, Lcom/jmgo/userevent/JGUserEventData;->vstr1:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final getAudioDE()I
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->soundManager:Lcom/jmgo/systemlibrary/tv/ApiSoundManager;

    const/16 v1, 0x42a

    invoke-virtual {v0, v1}, Lcom/jmgo/systemlibrary/tv/ApiSoundManager;->getId(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const-string v0, "error, please add interface"

    .line 2
    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public final getAudioMode()I
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->soundManager:Lcom/jmgo/systemlibrary/tv/ApiSoundManager;

    invoke-virtual {v0}, Lcom/jmgo/systemlibrary/tv/ApiSoundManager;->getAudioSoundMode()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const-string v0, "error, please add interface"

    .line 2
    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public final getDtsVirtualX()I
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->soundManager:Lcom/jmgo/systemlibrary/tv/ApiSoundManager;

    const/16 v1, 0x432

    invoke-virtual {v0, v1}, Lcom/jmgo/systemlibrary/tv/ApiSoundManager;->getId(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const-string v0, "error, please add interface"

    .line 2
    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public final setAudioDE(I)V
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->soundManager:Lcom/jmgo/systemlibrary/tv/ApiSoundManager;

    const/16 v1, 0x42

    invoke-virtual {v0, v1, p1}, Lcom/jmgo/systemlibrary/tv/ApiSoundManager;->setId(II)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->audioDE:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "error, please add interface"

    .line 3
    invoke-static {p1}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final setAudioMode(I)V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->soundManager:Lcom/jmgo/systemlibrary/tv/ApiSoundManager;

    invoke-virtual {v0, p1}, Lcom/jmgo/systemlibrary/tv/ApiSoundManager;->setAudioSoundMode(I)Z

    .line 2
    iput p1, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->audioMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, "error, please add interface"

    .line 3
    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    .line 4
    :goto_0
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseUserEvent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5
    invoke-direct {p0, p1}, Lcom/jmgo/setting/data/audio/AudioModeBean;->sendUserData(I)V

    :cond_0
    return-void
.end method

.method public final setDtsVirtualX(I)V
    .locals 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->soundManager:Lcom/jmgo/systemlibrary/tv/ApiSoundManager;

    const/16 v1, 0x4a

    invoke-virtual {v0, v1, p1}, Lcom/jmgo/systemlibrary/tv/ApiSoundManager;->setId(II)Z

    .line 2
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseAudioMode()Ljava/lang/String;

    move-result-object v0

    const-string v1, "enhancedsound"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p0}, Lcom/jmgo/setting/data/audio/AudioModeBean;->getAudioMode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/jmgo/setting/data/audio/AudioModeBean;->sendUserData(I)V

    .line 4
    :cond_0
    iput p1, p0, Lcom/jmgo/setting/data/audio/AudioModeBean;->dtsVirtualX:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "error, please add interface"

    .line 5
    invoke-static {p1}, Lcom/jmgo/setting/utils/Log;->i(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
