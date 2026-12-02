.class public final Lcom/jmgo/projectionsync/ProjectionSyncApi;
.super Ljava/lang/Object;
.source "ProjectionSyncApi.java"


# static fields
.field public static final ACCEPTED:I = 0x1

.field public static final ALREADY_REGISTERED:I = -0xc

.field public static final AMBIGUOUS_PEER_NAME:I = -0xe

.field public static final API_PERMISSION:Ljava/lang/String; = "com.jmgo.permission.PROJECTION_SYNC"

.field public static final APPLY_FAILED:I = -0x9

.field public static final AUTH_FAILED:I = -0x8

.field public static final BUSY:I = -0x5

.field public static final ERROR:I = -0x1

.field public static final FLAG_REQUIRE_ACK:I = 0x1

.field public static final INVALID_ARGUMENT:I = -0x2

.field public static final MAX_PAYLOAD_BYTES:I = 0xc000

.field public static final NOT_BONDED:I = -0xd

.field public static final NOT_CONFIGURED:I = -0x3

.field public static final NOT_CONNECTED:I = -0x4

.field public static final NO_REMOTE_ENDPOINT:I = -0xa

.field public static final OK:I = 0x0

.field public static final PAIRING_FAILED:I = -0xf

.field public static final PAYLOAD_TOO_LARGE:I = -0xb

.field public static final PEER_DISPLAY_CONTROL_PERMISSION:Ljava/lang/String; = "com.jmgo.permission.CONTROL_PEER_DISPLAY"

.field public static final SERVICE_NAME:Ljava/lang/String; = "jmgo_projection_sync"

.field public static final SETTINGS_SNAPSHOT_SCHEMA_VERSION:I = 0x3

.field public static final SETTING_AUDIO_BOOT_MUSIC:Ljava/lang/String; = "audio.boot_music"

.field public static final SETTING_AUDIO_KEY_TONE:Ljava/lang/String; = "audio.key_tone"

.field public static final SETTING_AUDIO_LOCAL_EFFECT:Ljava/lang/String; = "audio.local_effect"

.field public static final SETTING_AUDIO_OUTPUT:Ljava/lang/String; = "audio.output"

.field public static final SETTING_AUDIO_REDUCE_BASS:Ljava/lang/String; = "audio.reduce_bass"

.field public static final SETTING_IMAGE_AI_ENGINE:Ljava/lang/String; = "image.ai_engine"

.field public static final SETTING_IMAGE_GAME_MODE:Ljava/lang/String; = "image.game_mode"

.field public static final SETTING_IMAGE_HDR:Ljava/lang/String; = "image.hdr"

.field public static final SETTING_IMAGE_LIGHT_SOURCE_BRIGHTNESS:Ljava/lang/String; = "image.light_source_brightness"

.field public static final SETTING_IMAGE_MOTION_COMPENSATION:Ljava/lang/String; = "image.motion_compensation"

.field public static final SETTING_IMAGE_PICTURE_MODE:Ljava/lang/String; = "image.picture_mode"

.field public static final SETTING_IMAGE_SMART_CLARITY:Ljava/lang/String; = "image.smart_clarity"

.field public static final SETTING_SYSTEM_SHUTDOWN_DEFAULT_ACTION:Ljava/lang/String; = "system.shutdown_default_action"

.field public static final TIMEOUT:I = -0x6

.field public static final UNSUPPORTED:I = -0x7


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getService()Lcom/jmgo/projectionsync/IProjectionSyncService;
    .locals 1

    const-string v0, "jmgo_projection_sync"

    .line 1
    invoke-static {v0}, Landroid/os/ServiceManager;->waitForService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 2
    invoke-static {v0}, Lcom/jmgo/projectionsync/IProjectionSyncService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/jmgo/projectionsync/IProjectionSyncService;

    move-result-object v0

    return-object v0
.end method
