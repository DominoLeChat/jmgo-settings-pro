.class public final Lcom/jmgo/setting/recovery/OEMExpandedBridge;
.super Ljava/lang/Object;
.source "OEMExpandedBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;,
        Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;,
        Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;
    }
.end annotation


# static fields
.field private static final APPROVED:[Ljava/lang/String;

.field private static final ITEMS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final MEMC_LAST:Ljava/lang/String; = "picture.memc.last_enabled_level"

.field private static final PREF:Ljava/lang/String; = "jmgo_dashboard_toggle_restore_v1"

.field private static final TAG:Ljava/lang/String; = "JMGO_V78_OEM_ROUTE"

.field private static volatile audited:Z

.field private static volatile autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

.field private static volatile liveMenu:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Dialog;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;


# direct methods
.method static constructor <clinit>()V
    .locals 51

    .line 31
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    .line 35
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->liveMenu:Ljava/lang/ref/WeakReference;

    .line 51
    const/16 v0, 0x3f

    new-array v0, v0, [Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s313:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    .line 52
    const-string v3, "general.timer"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s314:Ljava/lang/String;

    invoke-static {v3, v4, v1, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s315:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v3

    .line 53
    const-string v5, "general.weather"

    invoke-static {v5, v4, v1, v3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v0, v4

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s316:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s47:Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v5

    .line 54
    const-string v6, "projection.autofocus"

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s317:Ljava/lang/String;

    invoke-static {v6, v7, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s50:Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v5

    .line 55
    const-string v6, "projection.manual_focus"

    invoke-static {v6, v7, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s318:Ljava/lang/String;

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s319:Ljava/lang/String;

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v6

    .line 56
    const-string v8, "projection.auto_keystone"

    invoke-static {v8, v7, v5, v6}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v5

    const/4 v6, 0x4

    aput-object v5, v0, v6

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s51:Ljava/lang/String;

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 57
    const-string v6, "projection.manual_keystone"

    invoke-static {v6, v7, v5, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/4 v5, 0x5

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s320:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    .line 58
    const-string v6, "projection.edges"

    invoke-static {v6, v7, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/4 v5, 0x6

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s321:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    .line 59
    const-string v6, "projection.position"

    invoke-static {v6, v7, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/4 v5, 0x7

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s322:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    .line 60
    const-string v6, "projection.align"

    invoke-static {v6, v7, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x8

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s323:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    .line 61
    const-string v6, "projection.preset"

    invoke-static {v6, v7, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x9

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s324:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    .line 62
    const-string v6, "picture.mode"

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s45:Ljava/lang/String;

    invoke-static {v6, v8, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0xa

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s325:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    .line 63
    const-string v6, "picture.profiles"

    invoke-static {v6, v8, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0xb

    aput-object v4, v0, v5

    const-string v4, "HDR"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 64
    const-string v5, "picture.hdr"

    const-string v6, "HDR"

    invoke-static {v5, v8, v6, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0xc

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s326:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    .line 65
    const-string v6, "picture.memc"

    invoke-static {v6, v8, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v5

    const/16 v6, 0xd

    aput-object v5, v0, v6

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    .line 67
    const-string v6, "picture.memc.native"

    invoke-static {v6, v8, v4, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0xe

    aput-object v4, v0, v5

    const-string v4, "HSV"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 68
    const-string v5, "picture.hsv"

    const-string v6, "HSV"

    invoke-static {v5, v8, v6, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0xf

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s327:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 69
    const-string v5, "picture.3d"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s327:Ljava/lang/String;

    invoke-static {v5, v8, v6, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x10

    aput-object v4, v0, v5

    const-string v4, "ALLM"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 70
    const-string v5, "picture.allm"

    const-string v6, "ALLM"

    invoke-static {v5, v8, v6, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x11

    aput-object v4, v0, v5

    const-string v4, "VRR"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 71
    const-string v5, "picture.vrr"

    const-string v6, "VRR"

    invoke-static {v5, v8, v6, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x12

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s328:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 72
    const-string v5, "picture.aisr"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s328:Ljava/lang/String;

    invoke-static {v5, v8, v6, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x13

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 73
    const-string v5, "audio.ai.soundpage"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s329:Ljava/lang/String;

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s330:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x14

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 74
    const-string v5, "audio.ai.voice.quick"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s331:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x15

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 75
    const-string v5, "audio.ai.dialogue.quick"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s332:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x16

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 76
    const-string v5, "audio.ai.night.quick"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s333:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x17

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 77
    const-string v5, "audio.ai.fine.quick"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s334:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x18

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 78
    const-string v5, "audio.ai.bass.quick"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s335:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x19

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 79
    const-string v5, "audio.ai.presets.quick"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s336:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x1a

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 80
    const-string v5, "audio.ai.voice.advanced"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s337:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x1b

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 81
    const-string v5, "audio.ai.dialogue.advanced"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s338:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x1c

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 82
    const-string v5, "audio.ai.night.advanced"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s339:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x1d

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 83
    const-string v5, "audio.ai.eq.advanced"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s340:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x1e

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 84
    const-string v5, "audio.ai.presets.advanced"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s341:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x1f

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 85
    const-string v5, "audio.ai.fine.advanced"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s342:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x20

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s343:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 86
    const-string v5, "audio.output"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s343:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x21

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s344:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 87
    const-string v5, "audio.mode"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s344:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x22

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s345:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 88
    const-string v5, "audio.bass"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s345:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x23

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s346:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 89
    const-string v5, "audio.keys"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s346:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x24

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s347:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 90
    const-string v5, "audio.boot"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s347:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x25

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s348:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 91
    const-string v5, "audio.spdif"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s348:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x26

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 92
    const-string v5, "network.wifi"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s349:Ljava/lang/String;

    const-string v9, "Wi-Fi"

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x27

    aput-object v4, v0, v5

    new-array v4, v2, [Ljava/lang/String;

    .line 95
    const-string v5, "network.bluetooth"

    const-string v6, "Bluetooth"

    const-string v9, "Bluetooth"

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x28

    aput-object v4, v0, v5

    const-string v4, "Ethernet"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 96
    const-string v5, "network.ethernet"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s349:Ljava/lang/String;

    const-string v9, "Ethernet"

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x29

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s350:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 97
    const-string v5, "signal.range"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s49:Ljava/lang/String;

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s350:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x2a

    aput-object v4, v0, v5

    const-string v4, "HDMI-CEC"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 98
    const-string v5, "signal.cec"

    const-string v9, "HDMI-CEC"

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x2b

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s351:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 99
    const-string v5, "signal.edid"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s351:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x2c

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s352:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 100
    const-string v5, "signal.refresh"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s352:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x2d

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s353:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 101
    const-string v5, "system.info"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s206:Ljava/lang/String;

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s353:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x2e

    aput-object v4, v0, v5

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s354:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 102
    const-string v5, "system.language"

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s354:Ljava/lang/String;

    invoke-static {v5, v6, v9, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    const/16 v5, 0x2f

    aput-object v4, v0, v5

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 103
    const-string v5, "system.timezone"

    invoke-static {v5, v6, v1, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v4, 0x30

    aput-object v1, v0, v4

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s208:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 104
    const-string v4, "system.log"

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s208:Ljava/lang/String;

    invoke-static {v4, v6, v5, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v4, 0x31

    aput-object v1, v0, v4

    new-array v1, v2, [Ljava/lang/String;

    .line 105
    const-string v4, "jmgo.temp"

    const-string v5, "JMGO Temp"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s355:Ljava/lang/String;

    invoke-static {v4, v5, v6, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v4, 0x32

    aput-object v1, v0, v4

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s356:Ljava/lang/String;

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    .line 106
    const-string v3, "projection.focus_move"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s357:Ljava/lang/String;

    invoke-static {v3, v7, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x33

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s358:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 107
    const-string v3, "projection.smart_align"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s358:Ljava/lang/String;

    invoke-static {v3, v7, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x34

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s359:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 108
    const-string v3, "projection.obstacle"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s359:Ljava/lang/String;

    invoke-static {v3, v7, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x35

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s360:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 109
    const-string v3, "projection.orientation"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s360:Ljava/lang/String;

    invoke-static {v3, v7, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x36

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s361:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 110
    const-string v3, "projection.aspect"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s361:Ljava/lang/String;

    invoke-static {v3, v7, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x37

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s362:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 111
    const-string v3, "projection.optical_zoom"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s363:Ljava/lang/String;

    invoke-static {v3, v7, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x38

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s364:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 112
    const-string v3, "projection.optical_shift"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s364:Ljava/lang/String;

    invoke-static {v3, v7, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x39

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s365:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 113
    const-string v3, "picture.imax"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s365:Ljava/lang/String;

    invoke-static {v3, v8, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x3a

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s366:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 114
    const-string v3, "picture.uniformity"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s366:Ljava/lang/String;

    invoke-static {v3, v8, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x3b

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s367:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 115
    const-string v3, "picture.eyeguard"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s367:Ljava/lang/String;

    invoke-static {v3, v7, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x3c

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s368:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 116
    const-string v3, "picture.low_blue"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s368:Ljava/lang/String;

    invoke-static {v3, v7, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x3d

    aput-object v1, v0, v3

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s369:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 117
    const-string v3, "picture.low_latency"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s369:Ljava/lang/String;

    invoke-static {v3, v8, v4, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v1

    const/16 v3, 0x3e

    aput-object v1, v0, v3

    .line 51
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->ITEMS:Ljava/util/List;

    .line 122
    const-string v49, "general.timer"

    const-string v50, "jmgo.temp"

    const-string v3, "projection.autofocus"

    const-string v4, "projection.manual_focus"

    const-string v5, "projection.focus_move"

    const-string v6, "projection.auto_keystone"

    const-string v7, "projection.manual_keystone"

    const-string v8, "projection.position"

    const-string v9, "projection.smart_align"

    const-string v10, "projection.obstacle"

    const-string v11, "projection.optical_zoom"

    const-string v12, "projection.optical_shift"

    const-string v13, "projection.orientation"

    const-string v14, "projection.aspect"

    const-string v15, "picture.mode"

    const-string v16, "picture.profiles"

    const-string v17, "picture.hdr"

    const-string v18, "picture.3d"

    const-string v19, "picture.imax"

    const-string v20, "picture.memc"

    const-string v21, "picture.aisr"

    const-string v22, "picture.hsv"

    const-string v23, "picture.uniformity"

    const-string v24, "picture.eyeguard"

    const-string v25, "picture.low_blue"

    const-string v26, "picture.allm"

    const-string v27, "picture.vrr"

    const-string v28, "signal.refresh"

    const-string v29, "picture.low_latency"

    const-string v30, "audio.mode"

    const-string v31, "audio.output"

    const-string v32, "audio.bass"

    const-string v33, "audio.ai.voice.quick"

    const-string v34, "audio.ai.dialogue.quick"

    const-string v35, "audio.ai.night.quick"

    const-string v36, "audio.ai.fine.quick"

    const-string v37, "audio.ai.bass.quick"

    const-string v38, "audio.ai.presets.quick"

    const-string v39, "audio.ai.voice.advanced"

    const-string v40, "audio.ai.dialogue.advanced"

    const-string v41, "audio.ai.night.advanced"

    const-string v42, "audio.ai.eq.advanced"

    const-string v43, "audio.ai.presets.advanced"

    const-string v44, "audio.ai.fine.advanced"

    const-string v45, "quick.next_input"

    const-string v46, "quick.airmouse"

    const-string v47, "quick.recents"

    const-string v48, "quick.phone_transfer"

    filled-new-array/range {v3 .. v50}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->APPROVED:[Ljava/lang/String;

    .line 334
    sput-boolean v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->audited:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static advance(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 10

    .line 813
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    if-eq p1, v0, :cond_0

    return-void

    .line 814
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->started:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2af8

    cmp-long v0, v0, v2

    const-string v1, "oem_route"

    const-string v2, "pipeline"

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-string v5, "JMGO_V78_OEM_ROUTE"

    if-gtz v0, :cond_d

    iget v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->polls:I

    add-int/2addr v0, v3

    iput v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->polls:I

    const/16 v6, 0x37

    if-le v0, v6, :cond_1

    goto/16 :goto_5

    .line 823
    :cond_1
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    const-wide/16 v0, 0xaa

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->again(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;J)V

    return-void

    .line 824
    :cond_2
    iget-boolean v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->categorySelected:Z

    const/4 v6, 0x0

    if-nez v0, :cond_5

    .line 825
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 826
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "list_module"

    const-string v7, "id"

    invoke-virtual {v0, v4, v7, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 825
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 827
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_4

    .line 828
    move-object v2, v0

    check-cast v2, Landroid/view/ViewGroup;

    .line 829
    nop

    :goto_0
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v6, v4, :cond_4

    .line 830
    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v7, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v7, v7, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->category:Ljava/lang/String;

    invoke-static {v4, v7}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->contains(Landroid/view/View;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 832
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v7, "setSelectorIndex"

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v8}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v4, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 833
    iput-boolean v3, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->categorySelected:Z

    .line 834
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CATEGORY_SELECTED "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v7, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v7, v7, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->category:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " index="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    iget-object v4, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    iget-object v7, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v7, v7, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    const-string v8, "category_selected"

    invoke-static {v4, v1, v7, v8}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 836
    goto :goto_1

    .line 837
    :catchall_0
    move-exception v4

    const-string v7, "Category selection failed"

    invoke-static {v5, v7, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 829
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 841
    :cond_4
    :goto_1
    const-wide/16 v0, 0xdc

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->again(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;J)V

    return-void

    .line 843
    :cond_5
    iget v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    iget-object v7, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v7, v7, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->path:[Ljava/lang/String;

    array-length v7, v7

    if-lt v0, v7, :cond_6

    .line 844
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ROUTE_DONE "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v0, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    iget-object p0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    iget-object p1, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object p1, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    const-string v0, "completed"

    invoke-static {p0, v2, p1, v0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    sput-object v4, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    return-void

    .line 848
    :cond_6
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_7

    move-object v0, v4

    goto :goto_2

    :cond_7
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    :goto_2
    iget-object v7, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v7, v7, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->path:[Ljava/lang/String;

    iget v8, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    aget-object v7, v7, v8

    invoke-static {v0, v7}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->findOEM(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 850
    if-eqz v0, :cond_c

    .line 852
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "getType"

    new-array v9, v6, [Ljava/lang/Class;

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v7, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 853
    if-nez v6, :cond_8

    const-string v6, ""

    goto :goto_3

    :cond_8
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 856
    :goto_3
    const-string v7, "toggle"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 857
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 858
    iget-object v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    iget-object v3, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v3, v3, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    const-string v6, "toggle_focus"

    invoke-static {v0, v2, v3, v6}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 859
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM_TOGGLE_NATIVE_FOCUS "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v2, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " path="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v2, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->path:[Ljava/lang/String;

    iget v3, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 860
    sput-object v4, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    return-void

    .line 862
    :cond_9
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    move-result v0

    .line 863
    if-eqz v0, :cond_b

    .line 864
    iget-object v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    iget-object v7, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v7, v7, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    const-string v8, "native_click_ok"

    invoke-static {v0, v2, v7, v8}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 865
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM_CLICK "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v2, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " segment="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v2, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->path:[Ljava/lang/String;

    iget v7, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    aget-object v2, v2, v7

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " type="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    iget v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    add-int/2addr v0, v3

    iput v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    .line 867
    iget v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    iget-object v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v2, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->path:[Ljava/lang/String;

    array-length v2, v2

    if-ne v0, v2, :cond_b

    .line 868
    sput-object v4, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 869
    iget-boolean v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->closeMemcAfterTwoSeconds:Z

    if-eqz v0, :cond_a

    .line 870
    sput-object p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 873
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda9;-><init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    const-wide/16 v3, 0x50

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 875
    :cond_a
    return-void

    .line 881
    :cond_b
    goto :goto_4

    .line 878
    :catchall_1
    move-exception v0

    .line 879
    iget-object v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    const-string v3, "click"

    invoke-static {v2, v1, v3, v0}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 880
    const-string v1, "OEM route click failed"

    invoke-static {v5, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 883
    :cond_c
    :goto_4
    const-wide/16 v0, 0x104

    invoke-static {p0, p1, v0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->again(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;J)V

    .line 884
    return-void

    .line 815
    :cond_d
    :goto_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ROUTE_TIMEOUT "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v0, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " step="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 816
    iget-object p0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    iget-object v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v0, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    const-string v5, "timeout"

    invoke-static {p0, v1, v0, v5}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 817
    iget-object p0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    iget-object v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v0, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    const-string v1, "failure_timeout"

    invoke-static {p0, v2, v0, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 818
    sput-object v4, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 819
    invoke-static {p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->discardHiddenMemcRoute(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    .line 820
    iget-object p0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s370:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->leaf:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object p1, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 821
    return-void
.end method

.method private static again(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;J)V
    .locals 2

    .line 987
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    if-ne p1, v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda12;-><init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 988
    :cond_0
    return-void
.end method

.method public static approved()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;",
            ">;"
        }
    .end annotation

    .line 201
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 202
    sget-object v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->APPROVED:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_15

    aget-object v5, v1, v3

    .line 203
    invoke-static {v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v4

    .line 204
    const-string v6, "quick.next_input"

    if-nez v4, :cond_3

    .line 205
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 206
    new-instance v10, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    const-string v8, ""

    const-string v9, "action"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s371:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s372:Ljava/lang/String;

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7

    .line 207
    :cond_0
    const-string v4, "quick.airmouse"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 208
    new-instance v10, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    const-string v8, ""

    const-string v9, "toggle"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s37:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s373:Ljava/lang/String;

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7

    .line 209
    :cond_1
    const-string v4, "quick.recents"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 210
    new-instance v10, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    const-string v8, ""

    const-string v9, "action"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s7:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s373:Ljava/lang/String;

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7

    .line 211
    :cond_2
    const-string v4, "quick.phone_transfer"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    .line 212
    new-instance v10, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    const-string v8, ""

    const-string v9, "action"

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s60:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s373:Ljava/lang/String;

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7

    .line 215
    :cond_3
    nop

    .line 216
    const-string v7, "projection."

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 217
    nop

    .line 218
    const-string v7, "focus"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s317:Ljava/lang/String;

    if-eqz v7, :cond_4

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s316:Ljava/lang/String;

    move-object v11, v8

    move-object v8, v7

    move-object v7, v11

    goto/16 :goto_5

    .line 219
    :cond_4
    const-string v7, "zoom"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "shift"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_1

    .line 220
    :cond_5
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s374:Ljava/lang/String;

    move-object v11, v8

    move-object v8, v7

    move-object v7, v11

    goto/16 :goto_5

    .line 219
    :cond_6
    :goto_1
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s375:Ljava/lang/String;

    move-object v11, v8

    move-object v8, v7

    move-object v7, v11

    goto/16 :goto_5

    .line 221
    :cond_7
    const-string v7, "picture."

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s376:Ljava/lang/String;

    const-string v9, ""

    if-eqz v7, :cond_e

    .line 222
    const-string v7, "picture.allm"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    const-string v7, "picture.vrr"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    .line 223
    const-string v7, "picture.low_latency"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_4

    .line 226
    :cond_8
    nop

    .line 227
    const-string v7, "picture.mode"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s377:Ljava/lang/String;

    if-nez v7, :cond_c

    const-string v7, "picture.profiles"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    .line 228
    const-string v7, "picture.hdr"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    const-string v7, "picture.3d"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    .line 229
    const-string v7, "picture.imax"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_3

    .line 230
    :cond_9
    const-string v7, "picture.eyeguard"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b

    const-string v7, "picture.low_blue"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    goto :goto_2

    .line 232
    :cond_a
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s378:Ljava/lang/String;

    move-object v11, v8

    move-object v8, v7

    move-object v7, v11

    goto :goto_5

    .line 231
    :cond_b
    :goto_2
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s379:Ljava/lang/String;

    move-object v11, v8

    move-object v8, v7

    move-object v7, v11

    goto :goto_5

    .line 229
    :cond_c
    :goto_3
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s380:Ljava/lang/String;

    move-object v11, v8

    move-object v8, v7

    move-object v7, v11

    goto :goto_5

    .line 224
    :cond_d
    :goto_4
    move-object v7, v8

    move-object v8, v9

    goto :goto_5

    .line 234
    :cond_e
    const-string v7, "signal.refresh"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f

    move-object v7, v8

    move-object v8, v9

    goto :goto_5

    .line 235
    :cond_f
    const-string v7, "audio."

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_10

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s329:Ljava/lang/String;

    move-object v8, v9

    goto :goto_5

    .line 236
    :cond_10
    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s373:Ljava/lang/String;

    move-object v8, v9

    .line 237
    :goto_5
    iget-boolean v9, v4, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->toggle:Z

    if-eqz v9, :cond_11

    const-string v9, "toggle"

    goto :goto_6

    :cond_11
    const-string v9, "page"

    .line 238
    :goto_6
    const-string v10, "projection.autofocus"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_12

    const-string v10, "projection.auto_keystone"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_12

    .line 239
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    :cond_12
    const-string v6, "action"

    move-object v9, v6

    .line 240
    :cond_13
    new-instance v10, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    iget-object v6, v4, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 202
    :cond_14
    :goto_7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 242
    :cond_15
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static auditNative(Landroid/content/Context;)V
    .locals 2

    .line 337
    sget-boolean v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->audited:Z

    if-eqz v0, :cond_0

    return-void

    .line 338
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->audited:Z

    .line 339
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 340
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;)V

    const-string p0, "jmgo-v81-eye-mode-audit"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 353
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 354
    return-void
.end method

.method public static bassState()Ljava/lang/Boolean;
    .locals 2

    .line 486
    const/16 v0, 0x340

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method private static bounded(Ljava/lang/Integer;I)Ljava/lang/Integer;
    .locals 1

    .line 396
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gt v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static catalogue()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;",
            ">;"
        }
    .end annotation

    .line 329
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->ITEMS:Ljava/util/List;

    return-object v0
.end method

.method private static commit(Landroid/content/Context;Ljava/lang/String;II)Z
    .locals 5

    .line 668
    const-string v0, "JMGO_V78_OEM_ROUTE"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1, p3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->writeLevel(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 669
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TOGGLE_NATIVE_REJECTED "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " desired="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s381:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 671
    return v1

    .line 673
    :cond_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 674
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TOGGLE_REQUEST "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " old="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " new="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " firstReadback="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    sget-object p2, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, p3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    const-wide/16 v3, 0x28a

    invoke-virtual {p2, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 691
    const/4 p0, 0x1

    return p0

    .line 692
    :catchall_0
    move-exception p2

    .line 693
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM toggle failed "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 694
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s382:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 695
    return v1
.end method

.method private static contains(Landroid/view/View;Ljava/lang/String;)Z
    .locals 4

    .line 990
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 991
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 992
    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 994
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 995
    check-cast p0, Landroid/view/ViewGroup;

    .line 996
    move v0, v2

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->contains(Landroid/view/View;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 998
    :cond_2
    return v2
.end method

.method private static currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 5

    .line 448
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "picture.allm"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "picture.vrr"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 450
    :cond_0
    const-string v1, "audio.bass"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    const/16 p0, 0x340

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 451
    :cond_1
    const-string v1, "audio.boot"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 p0, 0xe6

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 452
    :cond_2
    const-string v1, "picture.hdr"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x4

    if-eqz v1, :cond_3

    .line 454
    const/16 p0, 0x3f9

    invoke-static {p0, v2, v3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readTvRangeWithSource(III)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 456
    :cond_3
    const-string v1, "picture.eyeguard"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x2

    if-eqz v1, :cond_6

    .line 459
    const/16 p0, 0x13f

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object p0

    .line 460
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v4, :cond_5

    :cond_4
    move-object v0, p0

    :cond_5
    return-object v0

    .line 462
    :cond_6
    const-string v1, "picture.low_blue"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/16 p0, 0xd9

    invoke-static {p0, v4}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 463
    :cond_7
    const-string v1, "projection.focus_move"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 p0, 0xf6

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 465
    :cond_8
    const-string v1, "projection.obstacle"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/16 p0, 0xf4

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 467
    :cond_9
    const-string v1, "projection.orientation"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/16 p0, 0x203

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 468
    :cond_a
    const-string v1, "picture.uniformity"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/16 p0, 0x127

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 469
    :cond_b
    const-string v1, "picture.imax"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/16 p0, 0x183

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 470
    :cond_c
    const-string v1, "signal.refresh"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-static {p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readAutoHigh(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 471
    :cond_d
    const-string v1, "picture.aisr"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x3

    if-eqz v1, :cond_e

    const/16 p0, 0x423

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readTvRange(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 472
    :cond_e
    const-string v1, "picture.memc"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 473
    invoke-static {p0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_f

    const/16 p0, 0x3f7

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readTvRange(II)Ljava/lang/Integer;

    move-result-object v0

    .line 472
    :cond_f
    return-object v0

    .line 474
    :cond_10
    const-string v1, "audio.keys"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 475
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "sound_effects_enabled"

    const/4 v3, -0x1

    invoke-static {p0, v1, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    .line 477
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->bounded(Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 479
    :cond_11
    goto :goto_1

    .line 449
    :cond_12
    :goto_0
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readNativeGameSwitch(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 479
    :catchall_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM state read failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "JMGO_V78_OEM_ROUTE"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 480
    :goto_1
    return-object v0
.end method

.method public static cycleMemcLevels(Landroid/content/Context;)Z
    .locals 8

    .line 702
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-static {p0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 703
    :cond_0
    const-string v1, "picture.memc"

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 704
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ltz v3, :cond_4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x3

    if-le v3, v4, :cond_1

    goto :goto_0

    .line 705
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    rem-int/lit8 v3, v3, 0x4

    .line 706
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-lez v5, :cond_2

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {p0, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->storeMemcLast(Landroid/content/Context;I)Z

    move-result v5

    if-nez v5, :cond_2

    return v0

    .line 708
    :cond_2
    :try_start_0
    invoke-static {p0, v1, v3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->writeLevel(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 709
    :cond_3
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s8:Ljava/lang/String;

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s383:Ljava/lang/String;

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s384:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s385:Ljava/lang/String;

    filled-new-array {v1, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v1

    .line 710
    sget-object v5, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v6, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda10;

    invoke-direct {v6, p0, v3, v1, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda10;-><init>(Landroid/content/Context;I[Ljava/lang/String;Ljava/lang/Integer;)V

    const-wide/16 v1, 0x3b6

    invoke-virtual {v5, v6, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 731
    return v4

    .line 732
    :catchall_0
    move-exception p0

    const-string v1, "JMGO_V78_OEM_ROUTE"

    const-string v2, "MEMC_QUICK_CYCLE_FAILED"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0

    .line 704
    :cond_4
    :goto_0
    return v0

    .line 702
    :cond_5
    :goto_1
    return v0
.end method

.method private static data(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 489
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 490
    const-string v0, "Companion"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 491
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Landroid/content/Context;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static describe(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 147
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 148
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_1
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "picture.eyeguard"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x15

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "audio.ai.eq.advanced"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x24

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "signal.refresh"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x19

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "general.timer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x2e

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "picture.low_blue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x16

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "audio.ai.voice.advanced"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x21

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "audio.mode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x27

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "audio.bass"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x29

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "projection.orientation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xa

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "picture.low_latency"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x1a

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "projection.auto_keystone"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "audio.ai.dialogue.quick"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x1c

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "quick.next_input"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x2a

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "projection.position"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x5

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "quick.recents"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x2c

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "audio.ai.presets.advanced"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x25

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "audio.ai.fine.advanced"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x26

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "quick.phone_transfer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x2d

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "projection.obstacle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x7

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "audio.ai.presets.quick"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x20

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "audio.ai.voice.quick"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x1b

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "audio.ai.bass.quick"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x1f

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "projection.autofocus"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "picture.uniformity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x14

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "projection.aspect"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xb

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "projection.optical_shift"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x9

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "quick.airmouse"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x2b

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "projection.focus_move"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "audio.ai.night.advanced"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x23

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "picture.mode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xc

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "picture.memc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x11

    goto/16 :goto_1

    :sswitch_1f
    const-string v0, "picture.imax"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x10

    goto/16 :goto_1

    :sswitch_20
    const-string v0, "picture.allm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x17

    goto/16 :goto_1

    :sswitch_21
    const-string v0, "picture.aisr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x12

    goto/16 :goto_1

    :sswitch_22
    const-string v0, "projection.manual_keystone"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x4

    goto/16 :goto_1

    :sswitch_23
    const-string v0, "audio.ai.dialogue.advanced"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x22

    goto/16 :goto_1

    :sswitch_24
    const-string v0, "projection.optical_zoom"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x8

    goto/16 :goto_1

    :sswitch_25
    const-string v0, "audio.ai.night.quick"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x1d

    goto/16 :goto_1

    :sswitch_26
    const-string v0, "picture.vrr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x18

    goto/16 :goto_1

    :sswitch_27
    const-string v0, "picture.hsv"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x13

    goto :goto_1

    :sswitch_28
    const-string v0, "picture.hdr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xe

    goto :goto_1

    :sswitch_29
    const-string v0, "jmgo.temp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x2f

    goto :goto_1

    :sswitch_2a
    const-string v0, "picture.3d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xf

    goto :goto_1

    :sswitch_2b
    const-string v0, "projection.smart_align"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_2c
    const-string v0, "audio.ai.fine.quick"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x1e

    goto :goto_1

    :sswitch_2d
    const-string v0, "projection.manual_focus"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_2e
    const-string v0, "picture.profiles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xd

    goto :goto_1

    :sswitch_2f
    const-string v0, "audio.output"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x28

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 197
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s386:Ljava/lang/String;

    return-object p0

    .line 196
    :pswitch_0
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s387:Ljava/lang/String;

    return-object p0

    .line 195
    :pswitch_1
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s388:Ljava/lang/String;

    return-object p0

    .line 194
    :pswitch_2
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s389:Ljava/lang/String;

    return-object p0

    .line 193
    :pswitch_3
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s390:Ljava/lang/String;

    return-object p0

    .line 192
    :pswitch_4
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s391:Ljava/lang/String;

    return-object p0

    .line 191
    :pswitch_5
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s392:Ljava/lang/String;

    return-object p0

    .line 190
    :pswitch_6
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s393:Ljava/lang/String;

    return-object p0

    .line 189
    :pswitch_7
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s394:Ljava/lang/String;

    return-object p0

    .line 188
    :pswitch_8
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s395:Ljava/lang/String;

    return-object p0

    .line 187
    :pswitch_9
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s396:Ljava/lang/String;

    return-object p0

    .line 186
    :pswitch_a
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s397:Ljava/lang/String;

    return-object p0

    .line 185
    :pswitch_b
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s398:Ljava/lang/String;

    return-object p0

    .line 184
    :pswitch_c
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s399:Ljava/lang/String;

    return-object p0

    .line 183
    :pswitch_d
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s400:Ljava/lang/String;

    return-object p0

    .line 182
    :pswitch_e
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s401:Ljava/lang/String;

    return-object p0

    .line 181
    :pswitch_f
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s402:Ljava/lang/String;

    return-object p0

    .line 180
    :pswitch_10
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s403:Ljava/lang/String;

    return-object p0

    .line 179
    :pswitch_11
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s404:Ljava/lang/String;

    return-object p0

    .line 178
    :pswitch_12
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s405:Ljava/lang/String;

    return-object p0

    .line 177
    :pswitch_13
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s406:Ljava/lang/String;

    return-object p0

    .line 176
    :pswitch_14
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s407:Ljava/lang/String;

    return-object p0

    .line 175
    :pswitch_15
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s408:Ljava/lang/String;

    return-object p0

    .line 174
    :pswitch_16
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s409:Ljava/lang/String;

    return-object p0

    .line 173
    :pswitch_17
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s410:Ljava/lang/String;

    return-object p0

    .line 172
    :pswitch_18
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s411:Ljava/lang/String;

    return-object p0

    .line 171
    :pswitch_19
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s412:Ljava/lang/String;

    return-object p0

    .line 170
    :pswitch_1a
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s413:Ljava/lang/String;

    return-object p0

    .line 169
    :pswitch_1b
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s414:Ljava/lang/String;

    return-object p0

    .line 168
    :pswitch_1c
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s415:Ljava/lang/String;

    return-object p0

    .line 167
    :pswitch_1d
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s416:Ljava/lang/String;

    return-object p0

    .line 166
    :pswitch_1e
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s417:Ljava/lang/String;

    return-object p0

    .line 165
    :pswitch_1f
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s418:Ljava/lang/String;

    return-object p0

    .line 164
    :pswitch_20
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s419:Ljava/lang/String;

    return-object p0

    .line 163
    :pswitch_21
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s420:Ljava/lang/String;

    return-object p0

    .line 162
    :pswitch_22
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s421:Ljava/lang/String;

    return-object p0

    .line 161
    :pswitch_23
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s422:Ljava/lang/String;

    return-object p0

    .line 160
    :pswitch_24
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s423:Ljava/lang/String;

    return-object p0

    .line 159
    :pswitch_25
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s424:Ljava/lang/String;

    return-object p0

    .line 158
    :pswitch_26
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s425:Ljava/lang/String;

    return-object p0

    .line 157
    :pswitch_27
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s426:Ljava/lang/String;

    return-object p0

    .line 156
    :pswitch_28
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s427:Ljava/lang/String;

    return-object p0

    .line 155
    :pswitch_29
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s428:Ljava/lang/String;

    return-object p0

    .line 154
    :pswitch_2a
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s429:Ljava/lang/String;

    return-object p0

    .line 153
    :pswitch_2b
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s430:Ljava/lang/String;

    return-object p0

    .line 152
    :pswitch_2c
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s431:Ljava/lang/String;

    return-object p0

    .line 151
    :pswitch_2d
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s432:Ljava/lang/String;

    return-object p0

    .line 150
    :pswitch_2e
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s433:Ljava/lang/String;

    return-object p0

    .line 149
    :pswitch_2f
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s434:Ljava/lang/String;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7c56b9e7 -> :sswitch_2f
        -0x6d7c0126 -> :sswitch_2e
        -0x687ef3a2 -> :sswitch_2d
        -0x6424d9d9 -> :sswitch_2c
        -0x5dc12810 -> :sswitch_2b
        -0x5d49b27f -> :sswitch_2a
        -0x57ffad89 -> :sswitch_29
        -0x4bebd5fa -> :sswitch_28
        -0x4bebd425 -> :sswitch_27
        -0x4beb9fba -> :sswitch_26
        -0x4b1f9f17 -> :sswitch_25
        -0x39826707 -> :sswitch_24
        -0x339e95b6 -> :sswitch_23
        -0x31a9afe0 -> :sswitch_22
        -0x31920489 -> :sswitch_21
        -0x3191fa24 -> :sswitch_20
        -0x318e54b5 -> :sswitch_1f
        -0x318c9fe2 -> :sswitch_1e
        -0x318c7b6d -> :sswitch_1d
        -0x2019845a -> :sswitch_1c
        -0x1fc4fc29 -> :sswitch_1b
        0x791287c -> :sswitch_1a
        0x8cf9c1c -> :sswitch_19
        0x103e88d7 -> :sswitch_18
        0x112b496a -> :sswitch_17
        0x11cb73aa -> :sswitch_16
        0x148f078c -> :sswitch_15
        0x1d642283 -> :sswitch_14
        0x1e9c34c5 -> :sswitch_13
        0x2bb7034e -> :sswitch_12
        0x357fa1bd -> :sswitch_11
        0x3855c5a8 -> :sswitch_10
        0x3899ca4a -> :sswitch_f
        0x39cd7e77 -> :sswitch_e
        0x42b6e9e8 -> :sswitch_d
        0x442bf61f -> :sswitch_c
        0x48f894c5 -> :sswitch_b
        0x55a81497 -> :sswitch_a
        0x55be8a23 -> :sswitch_9
        0x564378b1 -> :sswitch_8
        0x599e99f7 -> :sswitch_7
        0x59a3ccbb -> :sswitch_6
        0x5c851bcc -> :sswitch_5
        0x618d8d55 -> :sswitch_4
        0x640baebf -> :sswitch_3
        0x64f8e995 -> :sswitch_2
        0x6c512b76 -> :sswitch_1
        0x7d259e04 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static discardHiddenMemcRoute(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 3

    .line 319
    const-string v0, "JMGO_V78_OEM_ROUTE"

    if-eqz p0, :cond_2

    iget-object v1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackRevealed:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 320
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    .line 321
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    .line 323
    :try_start_0
    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 324
    :cond_1
    const-string p0, "MEMC_SOLO_HIDDEN_MENU_DISCARDED"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    goto :goto_0

    .line 325
    :catchall_0
    move-exception p0

    .line 326
    const-string v1, "MEMC_SOLO_DISCARD_FAILED"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 328
    :goto_0
    return-void

    .line 319
    :cond_2
    :goto_1
    return-void
.end method

.method private static varargs entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;
    .locals 8

    .line 45
    new-instance v7, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;Lcom/jmgo/setting/recovery/OEMExpandedBridge$1;)V

    return-object v7
.end method

.method private static findOEM(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 1001
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 1003
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.jmgo.setting.widget.ConfigItem"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 1005
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getMTitleString"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1006
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    return-object p0

    .line 1007
    :catchall_0
    move-exception v1

    :cond_1
    nop

    .line 1009
    :cond_2
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    .line 1010
    check-cast p0, Landroid/view/ViewGroup;

    .line 1011
    nop

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v2, v1, :cond_4

    .line 1012
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->findOEM(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1013
    if-eqz v1, :cond_3

    return-object v1

    .line 1011
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1016
    :cond_4
    return-object v0

    .line 1001
    :cond_5
    :goto_1
    return-object v0
.end method

.method public static get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;
    .locals 3

    .line 331
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->ITEMS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    iget-object v2, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 332
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hasVisibleTitle(Landroid/view/View;Ljava/lang/String;)Z
    .locals 4

    .line 886
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 887
    :cond_0
    instance-of v1, p0, Landroid/widget/TextView;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 888
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 889
    if-eqz v1, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    .line 891
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 892
    check-cast p0, Landroid/view/ViewGroup;

    .line 893
    move v1, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 894
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->hasVisibleTitle(Landroid/view/View;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v2

    .line 893
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 896
    :cond_3
    return v0

    .line 886
    :cond_4
    :goto_1
    return v0
.end method

.method private static hideMemcNavigation(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 4

    .line 274
    const-string v0, "JMGO_V78_OEM_ROUTE"

    iget-boolean v1, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->closeMemcAfterTwoSeconds:Z

    if-eqz v1, :cond_5

    iget-boolean v1, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackRevealed:Z

    if-eqz v1, :cond_0

    goto :goto_2

    .line 275
    :cond_0
    iget-object v1, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    if-eqz v1, :cond_1

    return-void

    .line 276
    :cond_1
    if-nez p0, :cond_2

    return-void

    .line 277
    :cond_2
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 278
    if-nez v1, :cond_3

    return-void

    .line 280
    :cond_3
    :try_start_0
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 281
    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->alpha:F

    iput v3, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->savedAlpha:F

    .line 282
    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    iput v3, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->savedDim:F

    .line 283
    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    :goto_0
    iput-boolean v3, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->savedDimFlag:Z

    .line 284
    iput-object p0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    .line 285
    const/4 p0, 0x0

    iput p0, v2, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 286
    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v3, v3, -0x3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 287
    iput p0, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 288
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 289
    const-string p0, "MEMC_SOLO_NAV_HIDDEN_BEFORE_FIRST_FRAME"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 293
    goto :goto_1

    .line 290
    :catchall_0
    move-exception p0

    .line 291
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    .line 292
    const-string p1, "MEMC_SOLO_NAV_HIDE_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 294
    :goto_1
    return-void

    .line 274
    :cond_5
    :goto_2
    return-void
.end method

.method public static invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 2

    .line 738
    if-eqz p2, :cond_0

    const-string v0, "audio.ai."

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 739
    const-string v0, "audio.ai.soundpage"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 740
    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/SoundShortcutActions;->executeLeaf(Landroid/content/Context;Ljava/lang/String;)Z

    .line 741
    return-void

    .line 743
    :cond_0
    const-string v0, "picture.memc"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 744
    const-string p2, "picture.memc.native"

    invoke-static {p0, p1, p2, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;Z)V

    .line 745
    return-void

    .line 747
    :cond_1
    invoke-static {p0, p1, p2, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;Z)V

    .line 748
    return-void
.end method

.method private static invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;Z)V
    .locals 8

    .line 750
    const-string v0, "picture.memc.native"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "JMGO_V78_OEM_ROUTE"

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 751
    const-string p0, "N5SUM_MEMC_SELECTOR_BLOCKED_UNVALIDATED_HARDWARE"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 754
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 755
    sget-object v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 756
    if-eqz v2, :cond_1

    iget-boolean v3, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->closeMemcAfterTwoSeconds:Z

    if-eqz v3, :cond_1

    .line 757
    invoke-static {v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->discardHiddenMemcRoute(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    .line 758
    :cond_1
    invoke-static {p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v2

    .line 759
    if-nez v2, :cond_2

    return-void

    .line 760
    :cond_2
    const-string v3, "jmgo.temp"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 761
    if-eqz p1, :cond_3

    invoke-static {p1}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->openFromQuick(Landroid/app/Dialog;)V

    goto :goto_0

    .line 762
    :cond_3
    invoke-static {p0}, Lcom/jmgo/setting/recovery/JmgoTempOpenBridge;->openFromContext(Landroid/content/Context;)V

    .line 763
    :goto_0
    return-void

    .line 765
    :cond_4
    iget-boolean v3, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->toggle:Z

    if-eqz v3, :cond_5

    .line 766
    invoke-static {p0, p2, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;)Z

    return-void

    .line 768
    :cond_5
    new-instance v3, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    invoke-direct {v3, v2, p0, p3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;-><init>(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;Landroid/content/Context;Z)V

    .line 769
    sput-object v3, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 770
    const-string p3, "handler_oem_route"

    const-string v4, "pipeline"

    invoke-static {p0, v4, p2, p3}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 771
    const-string p3, "requested"

    const-string v5, "oem_route"

    invoke-static {p0, v5, p2, p3}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    :try_start_0
    sget-object p3, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->liveMenu:Ljava/lang/ref/WeakReference;

    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/app/Dialog;

    .line 774
    if-eqz p3, :cond_6

    invoke-virtual {p3}, Landroid/app/Dialog;->isShowing()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 775
    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v6

    .line 776
    if-eqz v6, :cond_6

    invoke-virtual {v6}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-virtual {v6}, Landroid/view/View;->hasWindowFocus()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 777
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ROUTE_REUSE_LIVE_MENU "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 778
    const-string p1, "reused_live_menu"

    invoke-static {p0, v5, p2, p1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 779
    sget-object p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda7;

    invoke-direct {v2, p3, v3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda7;-><init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    const-wide/16 v3, 0x50

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 780
    return-void

    .line 783
    :cond_6
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    const-string v6, "com.jmgo.setting.SettingService"

    invoke-virtual {p3, p0, v6}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 784
    const-string v6, "android.settings.SETTINGS"

    invoke-virtual {p3, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 785
    const-string v6, "clone_compact_parent"

    const/4 v7, 0x1

    invoke-virtual {p3, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 786
    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 787
    :cond_7
    invoke-virtual {p0, p3}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 788
    const-string p1, "transition_start_service"

    invoke-static {p0, v4, p2, p1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 789
    sget-object p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance p3, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda8;

    invoke-direct {p3, v3, p2, p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda8;-><init>(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;Ljava/lang/String;Landroid/content/Context;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;)V

    const-wide/16 v3, 0x2cec

    invoke-virtual {p1, p3, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 798
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "ROUTE_START "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " category="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p3, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->category:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " path="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p3, v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->path:[Ljava/lang/String;

    invoke-static {p3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 802
    goto :goto_1

    .line 799
    :catchall_0
    move-exception p1

    .line 800
    const-string p3, "open"

    invoke-static {p0, v5, p3, p1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->failure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 801
    sput-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Route open failed "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 803
    :goto_1
    return-void
.end method

.method public static isBooleanSwitch(Ljava/lang/String;)Z
    .locals 1

    .line 422
    const-string v0, "picture.hdr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "audio.bass"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "picture.allm"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 423
    const-string v0, "picture.vrr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "audio.keys"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 424
    const-string v0, "audio.boot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "picture.eyeguard"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 425
    const-string v0, "picture.low_blue"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "projection.focus_move"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 426
    const-string v0, "picture.uniformity"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "picture.imax"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 427
    const-string v0, "signal.refresh"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "picture.aisr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 428
    const-string v0, "picture.memc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "projection.obstacle"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 429
    const-string v0, "projection.orientation"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 422
    :goto_1
    return p0
.end method

.method private static isNativeMemcSelectorVisible(Landroid/app/Dialog;)Z
    .locals 2

    .line 899
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 900
    :cond_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 901
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s326:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->hasVisibleTitle(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 902
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s8:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->hasVisibleTitle(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 903
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s435:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->hasVisibleTitle(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 904
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s384:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->hasVisibleTitle(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 905
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s436:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->hasVisibleTitle(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 901
    :goto_0
    return v0

    .line 899
    :cond_2
    :goto_1
    return v0
.end method

.method static synthetic lambda$advance$10(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 1

    .line 873
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->waitForMemcFeedback(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;I)V

    return-void
.end method

.method static synthetic lambda$again$13(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 0

    .line 987
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->advance(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    return-void
.end method

.method static synthetic lambda$auditNative$0(Landroid/content/Context;)V
    .locals 14

    .line 341
    const-string v12, "projection.orientation"

    const-string v13, "audio.bass"

    const-string v0, "picture.eyeguard"

    const-string v1, "picture.low_blue"

    const-string v2, "projection.focus_move"

    const-string v3, "picture.uniformity"

    const-string v4, "picture.imax"

    const-string v5, "signal.refresh"

    const-string v6, "picture.aisr"

    const-string v7, "picture.memc"

    const-string v8, "picture.hdr"

    const-string v9, "picture.allm"

    const-string v10, "picture.vrr"

    const-string v11, "projection.obstacle"

    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

    move-result-object v0

    .line 345
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xe

    if-ge v1, v2, :cond_1

    aget-object v2, v0, v1

    .line 346
    invoke-static {p0, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    .line 347
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "V81_READONLY_AUDIT id="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " raw="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "JMGO_V78_OEM_ROUTE"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    const-string v3, "picture.eyeguard"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 349
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "V81_EYE_STATE legacyGlare="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xdd

    const/4 v5, 0x3

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " detectionMode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 350
    const/16 v3, 0x13f

    const/4 v5, 0x4

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->readDlpRange(II)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " KD11CN supported=off,normal"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 349
    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 353
    :cond_1
    return-void
.end method

.method static synthetic lambda$commit$4(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 4

    .line 678
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 679
    const-string v1, "JMGO_V78_OEM_ROUTE"

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v2, p2, :cond_0

    goto :goto_2

    .line 684
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TOGGLE_VERIFIED "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " level="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 685
    const-string p2, "audio.bass"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "projection.focus_move"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 686
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 687
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s345:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s118:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 688
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-nez p2, :cond_3

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s66:Ljava/lang/String;

    goto :goto_1

    :cond_3
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s65:Ljava/lang/String;

    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 686
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->show(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_3

    .line 680
    :cond_4
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TOGGLE_UNCONFIRMED "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " requested="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " actual="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s437:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 682
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 690
    :cond_5
    :goto_3
    return-void
.end method

.method static synthetic lambda$cycleMemcLevels$5(Landroid/content/Context;I[Ljava/lang/String;)V
    .locals 3

    .line 720
    const-string v0, "picture.memc"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 721
    const-string v1, "JMGO_V78_OEM_ROUTE"

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p1, :cond_1

    .line 722
    if-lez p1, :cond_0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->storeMemcLast(Landroid/content/Context;I)Z

    .line 723
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MEMC \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object p2, p2, p1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->show(Landroid/content/Context;Ljava/lang/String;)V

    .line 724
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "MEMC_QUICK_CYCLE_LATE_VERIFIED "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 726
    :cond_1
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s438:Ljava/lang/String;

    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->show(Landroid/content/Context;Ljava/lang/String;)V

    .line 727
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "MEMC_QUICK_CYCLE_UNCONFIRMED requested="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " actual="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    :goto_0
    return-void
.end method

.method static synthetic lambda$cycleMemcLevels$6(Landroid/content/Context;I[Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 2

    .line 711
    const-string v0, "picture.memc"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 712
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_1

    .line 713
    if-lez p1, :cond_0

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->storeMemcLast(Landroid/content/Context;I)Z

    .line 714
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MEMC \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object p2, p2, p1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/QuickCenterFeedback;->show(Landroid/content/Context;Ljava/lang/String;)V

    .line 715
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "MEMC_QUICK_CYCLE_VERIFIED "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " -> "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_V78_OEM_ROUTE"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 716
    return-void

    .line 719
    :cond_1
    sget-object p3, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda11;-><init>(Landroid/content/Context;I[Ljava/lang/String;)V

    const-wide/16 p0, 0x2ee

    invoke-virtual {p3, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 730
    return-void
.end method

.method static synthetic lambda$invoke$7(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 0

    .line 779
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->advance(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    return-void
.end method

.method static synthetic lambda$invoke$8(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;Ljava/lang/String;Landroid/content/Context;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;)V
    .locals 2

    .line 790
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    if-ne v0, p0, :cond_0

    .line 791
    const/4 v0, 0x0

    sput-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 792
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->discardHiddenMemcRoute(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    .line 793
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ROUTE_STALE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " step="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->step:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_V78_OEM_ROUTE"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    const-string v0, "oem_route"

    const-string v1, "stale"

    invoke-static {p2, v0, p1, v1}, Lcom/jmgo/setting/recovery/SettingsPlusDiagnostics;->event(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 795
    iget-object p0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->context:Landroid/content/Context;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s439:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p3, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 797
    :cond_0
    return-void
.end method

.method static synthetic lambda$onMenuBuilt$9(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 0

    .line 810
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->advance(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    return-void
.end method

.method static synthetic lambda$rearmMemcFeedbackDismiss$11(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;ILandroid/app/Dialog;)V
    .locals 2

    .line 944
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    if-eq v0, p0, :cond_0

    return-void

    .line 945
    :cond_0
    iget-object p0, p0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackEpoch:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    const-string v0, "JMGO_V78_OEM_ROUTE"

    if-eq p0, p1, :cond_1

    .line 946
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "MEMC_FEEDBACK_OLD_TIMER_SKIPPED epoch="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 947
    return-void

    .line 949
    :cond_1
    invoke-static {p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->isNativeMemcSelectorVisible(Landroid/app/Dialog;)Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_2

    .line 950
    sput-object v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 951
    const-string p0, "MEMC_FEEDBACK_AUTO_CLOSE_SKIPPED_NAV_CHANGED"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 952
    return-void

    .line 954
    :cond_2
    sput-object v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 956
    :try_start_0
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 957
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "MEMC_FEEDBACK_AUTO_CLOSED epoch="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " after_last_press_ms=2000"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 961
    goto :goto_0

    .line 959
    :catchall_0
    move-exception p0

    .line 960
    const-string p1, "MEMC_FEEDBACK_AUTO_CLOSE_FAILED"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 962
    :goto_0
    return-void
.end method

.method static synthetic lambda$rememberNativeMemcSelection$1(Landroid/content/Context;I)V
    .locals 2

    .line 388
    const-string v0, "picture.memc"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 389
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, p1, :cond_0

    .line 390
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->storeMemcLast(Landroid/content/Context;I)Z

    goto :goto_0

    .line 391
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MEMC_NATIVE_LAST_UNCONFIRMED requested="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " actual="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "JMGO_V78_OEM_ROUTE"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    :goto_0
    return-void
.end method

.method static synthetic lambda$toggleOem$2(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 606
    return-void
.end method

.method static synthetic lambda$toggleOem$3(Landroid/content/Context;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 608
    const-string p2, "JMGO_V78_OEM_ROUTE"

    const-string p3, "V81_EYE_USER_CONFIRMED_OFF"

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    const/4 p2, 0x2

    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->commit(Landroid/content/Context;Ljava/lang/String;II)Z

    .line 610
    return-void
.end method

.method static synthetic lambda$waitForMemcFeedback$12(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;I)V
    .locals 0

    .line 979
    add-int/lit8 p2, p2, 0x1

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->waitForMemcFeedback(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;I)V

    return-void
.end method

.method private static memcLast(Landroid/content/Context;)I
    .locals 2

    .line 359
    const-string v0, "jmgo_dashboard_toggle_restore_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "picture.memc.last_enabled_level"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 360
    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    const/4 v0, 0x3

    if-gt p0, v0, :cond_0

    move v1, p0

    :cond_0
    return v1
.end method

.method private static nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 495
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->data(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 496
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 497
    return-void
.end method

.method public static onMemcNativeUserActivity(Landroid/app/Dialog;Landroid/view/InputEvent;)V
    .locals 4

    .line 912
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 913
    if-eqz v0, :cond_6

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    iget-object v1, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    if-ne v1, p0, :cond_6

    iget-boolean v1, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackRevealed:Z

    if-eqz v1, :cond_6

    .line 915
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 916
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->isNativeMemcSelectorVisible(Landroid/app/Dialog;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 917
    :cond_1
    instance-of v1, p1, Landroid/view/KeyEvent;

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 918
    move-object v1, p1

    check-cast v1, Landroid/view/KeyEvent;

    invoke-virtual {v1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    .line 919
    if-eqz v1, :cond_2

    if-eq v1, v2, :cond_2

    return-void

    .line 920
    :cond_2
    goto :goto_0

    :cond_3
    instance-of v1, p1, Landroid/view/MotionEvent;

    if-eqz v1, :cond_5

    .line 921
    move-object v1, p1

    check-cast v1, Landroid/view/MotionEvent;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 922
    if-eqz v1, :cond_4

    const/4 v3, 0x2

    if-eq v1, v3, :cond_4

    if-eq v1, v2, :cond_4

    const/4 v2, 0x5

    if-eq v1, v2, :cond_4

    const/4 v2, 0x6

    if-eq v1, v2, :cond_4

    const/16 v2, 0x8

    if-eq v1, v2, :cond_4

    const/4 v2, 0x7

    if-eq v1, v2, :cond_4

    const/16 v2, 0xb

    if-eq v1, v2, :cond_4

    const/16 v2, 0xc

    if-eq v1, v2, :cond_4

    .line 930
    return-void

    .line 931
    :cond_4
    nop

    .line 932
    :goto_0
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->rearmMemcFeedbackDismiss(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    .line 933
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "MEMC_FEEDBACK_NATIVE_ACTIVITY_TIMER_RESET source="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 934
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 933
    const-string p1, "JMGO_V78_OEM_ROUTE"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    return-void

    .line 931
    :cond_5
    return-void

    .line 915
    :cond_6
    :goto_1
    return-void
.end method

.method public static onMenuBuilt(Landroid/app/Dialog;)V
    .locals 5

    .line 805
    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->liveMenu:Ljava/lang/ref/WeakReference;

    .line 806
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 807
    if-eqz v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->started:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2af8

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    goto :goto_0

    .line 809
    :cond_1
    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->hideMemcNavigation(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    .line 810
    sget-object v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda4;-><init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    const-wide/16 v3, 0xf0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 811
    return-void

    .line 807
    :cond_2
    :goto_0
    return-void
.end method

.method private static readAutoHigh(Landroid/content/Context;)Ljava/lang/Integer;
    .locals 5

    .line 441
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.jmgo.systemlibrary.tv.ApiPictureManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 442
    const-string v2, "getInstance"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 443
    const-string v2, "getAutoHighRefreshRate"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->bounded(Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 444
    :catchall_0
    move-exception p0

    const-string v1, "JMGO_V78_OEM_ROUTE"

    const-string v2, "Auto high refresh read unavailable"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static readDlpRange(II)Ljava/lang/Integer;
    .locals 4

    .line 400
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.OemDlpBinderClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 401
    const-string v2, "get"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 402
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->bounded(Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 403
    :catchall_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM DLP get failed key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "JMGO_V78_OEM_ROUTE"

    invoke-static {v1, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static readNativeGameSwitch(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 5

    .line 433
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.jmgo.systemlibrary.tv.ApiTVManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 434
    const-string v2, "getInstance"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 435
    const-string v2, "picture.allm"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "getAllmMode"

    goto :goto_0

    :cond_0
    const-string v2, "getVrrMode"

    .line 436
    :goto_0
    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->bounded(Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 437
    :catchall_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Native game state unavailable "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "JMGO_V78_OEM_ROUTE"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static readTvRange(II)Ljava/lang/Integer;
    .locals 6

    .line 407
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.OemSoundBinderClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 409
    const/16 v2, 0x3f7

    if-ne p0, v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    .line 410
    :goto_0
    const-string v3, "getTvValue"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 411
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->bounded(Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 412
    :catchall_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM TV get failed key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "JMGO_V78_OEM_ROUTE"

    invoke-static {v1, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static readTvRangeWithSource(III)Ljava/lang/Integer;
    .locals 5

    .line 416
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.jmgo.setting.recovery.OemSoundBinderClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 417
    const-string v2, "getTvValue"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 418
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->bounded(Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 419
    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OEM TV read failed "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "JMGO_V78_OEM_ROUTE"

    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static rearmMemcFeedbackDismiss(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 3

    .line 939
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    if-ne v0, p1, :cond_1

    iget-boolean v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackRevealed:Z

    if-eqz v0, :cond_1

    if-eqz p0, :cond_1

    .line 940
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 941
    :cond_0
    iget-object v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackEpoch:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 942
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MEMC_FEEDBACK_ARMED epoch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " delay_ms=2000"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JMGO_V78_OEM_ROUTE"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 943
    sget-object v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda13;

    invoke-direct {v2, p1, v0, p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda13;-><init>(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;ILandroid/app/Dialog;)V

    const-wide/16 p0, 0x7d0

    invoke-virtual {v1, v2, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 963
    return-void

    .line 940
    :cond_1
    :goto_0
    return-void
.end method

.method public static rememberBeforeNativeMemcOff(Landroid/content/Context;I)V
    .locals 3

    .line 372
    if-eqz p0, :cond_4

    if-eqz p1, :cond_0

    goto :goto_1

    .line 373
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 374
    :cond_1
    const-string p1, "picture.memc"

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    .line 375
    const-string v0, "JMGO_V78_OEM_ROUTE"

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x3

    if-gt v1, v2, :cond_2

    .line 376
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->storeMemcLast(Landroid/content/Context;I)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 377
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MEMC_LAST_BEFORE_MANUAL_OFF level="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 378
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MEMC_LAST_BEFORE_OFF_NO_ACTIVE_LEVEL actual="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    :cond_3
    :goto_0
    return-void

    .line 372
    :cond_4
    :goto_1
    return-void
.end method

.method public static rememberNativeMemcSelection(Landroid/content/Context;I)V
    .locals 2

    .line 382
    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-lt p1, v0, :cond_3

    const/4 v0, 0x3

    if-le p1, v0, :cond_0

    goto :goto_1

    .line 383
    :cond_0
    invoke-static {p0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 384
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 387
    :goto_0
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;I)V

    const-wide/16 p0, 0x258

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 393
    return-void

    .line 382
    :cond_3
    :goto_1
    return-void
.end method

.method private static revealMemcOnly(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V
    .locals 3

    .line 296
    iget-boolean v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackRevealed:Z

    if-eqz v0, :cond_0

    return-void

    .line 297
    :cond_0
    iget-object v0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    const-string v1, "JMGO_V78_OEM_ROUTE"

    if-eq v0, p0, :cond_1

    .line 298
    const-string p0, "MEMC_SOLO_NAV_WAS_NOT_HIDDEN"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    return-void

    .line 301
    :cond_1
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 302
    if-nez p0, :cond_2

    return-void

    .line 304
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 305
    iget v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->savedAlpha:F

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 306
    iget v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->savedDim:F

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 307
    iget-boolean v2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->savedDimFlag:Z

    if-eqz v2, :cond_3

    .line 308
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v2, v2, 0x2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 309
    :cond_3
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v2, v2, -0x3

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 310
    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 311
    const/4 p0, 0x1

    iput-boolean p0, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackRevealed:Z

    .line 312
    const-string p0, "MEMC_SOLO_SELECTOR_REVEALED"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 315
    goto :goto_1

    .line 313
    :catchall_0
    move-exception p0

    .line 314
    const-string p1, "MEMC_SOLO_SELECTOR_REVEAL_FAILED"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 316
    :goto_1
    return-void
.end method

.method private static storeMemcLast(Landroid/content/Context;I)Z
    .locals 3

    .line 363
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    if-lt p1, v1, :cond_2

    const/4 v1, 0x3

    if-le p1, v1, :cond_0

    goto :goto_1

    .line 364
    :cond_0
    const-string v1, "jmgo_dashboard_toggle_restore_v1"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 365
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "picture.memc.last_enabled_level"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    .line 366
    const-string v0, "JMGO_V78_OEM_ROUTE"

    if-eqz p0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MEMC_LAST_PERSISTED level="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 367
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MEMC_LAST_PERSIST_FAILED level="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    :goto_0
    return p0

    .line 363
    :cond_2
    :goto_1
    return v0
.end method

.method private static varargs toggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;
    .locals 8

    .line 48
    new-instance v7, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    const/4 v4, 0x1

    const/4 v6, 0x0

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;Lcom/jmgo/setting/recovery/OEMExpandedBridge$1;)V

    return-object v7
.end method

.method public static toggleMemcHotkey(Landroid/content/Context;)Z
    .locals 7

    .line 558
    invoke-static {p0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "JMGO_V78_OEM_ROUTE"

    if-nez v0, :cond_0

    .line 559
    const-string p0, "N5SUM_MEMC_HOTKEY_BLOCKED_UNVALIDATED_HARDWARE"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    return v1

    .line 563
    :cond_0
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 566
    const/4 v3, 0x0

    const-string v4, "picture.memc"

    const/4 v5, 0x1

    if-eqz v0, :cond_2

    iget-boolean v6, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackRevealed:Z

    if-eqz v6, :cond_2

    iget-object v6, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    if-eqz v6, :cond_2

    iget-object v6, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    .line 567
    invoke-virtual {v6}, Landroid/app/Dialog;->isShowing()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 568
    invoke-static {p0, v4, v3, v5, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;ZZ)Z

    move-result p0

    .line 569
    if-eqz p0, :cond_1

    .line 570
    iget-object v1, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->hiddenMenu:Landroid/app/Dialog;

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->rearmMemcFeedbackDismiss(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    .line 571
    const-string v0, "MEMC_REPEAT_PRESS_KEEP_STRIP_VISIBLE_2SEC"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    :cond_1
    return p0

    .line 577
    :cond_2
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->pending:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 578
    if-eqz v0, :cond_4

    iget-boolean v0, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->closeMemcAfterTwoSeconds:Z

    if-eqz v0, :cond_4

    .line 579
    invoke-static {p0, v4, v3, v5, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;ZZ)Z

    move-result p0

    .line 580
    if-eqz p0, :cond_3

    .line 582
    const-string v0, "MEMC_REPEAT_PRESS_DURING_NAV_KEEP_POPUP"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    :cond_3
    return p0

    .line 586
    :cond_4
    invoke-static {p0, v4, v3, v5, v5}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;ZZ)Z

    move-result p0

    return p0
.end method

.method public static toggleOem(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 549
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p0

    return p0
.end method

.method public static toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 2

    .line 551
    const-string v0, "picture.memc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 552
    const-string p0, "JMGO_V78_OEM_ROUTE"

    const-string p1, "N5SUM_MEMC_ACTION_BLOCKED_UNVALIDATED_HARDWARE"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 554
    :cond_0
    invoke-static {p0, p1, p2, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;Z)Z

    move-result p0

    return p0
.end method

.method private static toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;Z)Z
    .locals 1

    .line 589
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;ZZ)Z

    move-result p0

    return p0
.end method

.method private static toggleOem(Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;ZZ)Z
    .locals 8

    .line 593
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 594
    const-string v1, "JMGO_V78_OEM_ROUTE"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 595
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "TOGGLE_REFUSED_UNKNOWN "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s440:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 597
    return v2

    .line 601
    :cond_0
    const-string v3, "picture.eyeguard"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v5, :cond_2

    .line 603
    :try_start_0
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-object p4, Lcom/jmgo/setting/plus/Tr;->s441:Ljava/lang/String;

    .line 604
    invoke-virtual {p3, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    sget-object p4, Lcom/jmgo/setting/plus/Tr;->s442:Ljava/lang/String;

    .line 605
    invoke-virtual {p3, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    sget-object p4, Lcom/jmgo/setting/plus/Tr;->s72:Ljava/lang/String;

    new-instance v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda5;-><init>()V

    .line 606
    invoke-virtual {p3, p4, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    sget-object p4, Lcom/jmgo/setting/plus/Tr;->s443:Ljava/lang/String;

    new-instance v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda6;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 607
    invoke-virtual {p3, p4, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 610
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 611
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p3

    if-eqz p3, :cond_1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 612
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p3

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->type:I

    invoke-virtual {p3, p2}, Landroid/view/Window;->setType(I)V

    .line 613
    :cond_1
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 614
    return v6

    .line 615
    :catchall_0
    move-exception p1

    .line 616
    const-string p2, "V81_EYE_OFF_CONFIRM_UNAVAILABLE"

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 617
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s444:Ljava/lang/String;

    invoke-static {p0, p1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 618
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 619
    return v2

    .line 622
    :cond_2
    const-string v4, "picture.memc"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 626
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_4

    .line 627
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {p0, v3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->storeMemcLast(Landroid/content/Context;I)Z

    move-result v3

    if-nez v3, :cond_3

    .line 628
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s445:Ljava/lang/String;

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 629
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 630
    return v2

    .line 632
    :cond_3
    goto :goto_0

    .line 634
    :cond_4
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->memcLast(Landroid/content/Context;)I

    move-result v2

    .line 635
    if-lez v2, :cond_5

    move v6, v2

    .line 636
    :cond_5
    if-nez v2, :cond_6

    .line 637
    const-string v2, "MEMC_LAST_UNKNOWN_FIRST_USE_LOW_DEFAULT"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    :cond_6
    move v2, v6

    :goto_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {p0, p1, v3, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->commit(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result p1

    .line 640
    if-eqz p1, :cond_8

    .line 641
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "V96_6_MEMC_RESTORE_TOGGLE old="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " new="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " remembered="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 642
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->memcLast(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 641
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    if-eqz p4, :cond_7

    .line 644
    const-string p4, "picture.memc.native"

    invoke-static {p0, p2, p4, p3}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->invoke(Landroid/content/Context;Landroid/app/Dialog;Ljava/lang/String;Z)V

    goto :goto_1

    .line 645
    :cond_7
    const-string p0, "MEMC_REPEAT_PRESS_FEEDBACK_REUSED_NO_REOPEN"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    :cond_8
    :goto_1
    return p1

    .line 650
    :cond_9
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    move v2, v5

    goto :goto_4

    .line 651
    :cond_a
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const-string p3, "jmgo_dashboard_toggle_restore_v1"

    if-lez p2, :cond_b

    .line 653
    invoke-virtual {p0, p3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 654
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 655
    goto :goto_4

    .line 657
    :cond_b
    invoke-virtual {p0, p3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2, p1, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 658
    const-string p3, "picture.hdr"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_c

    const/4 v5, 0x4

    goto :goto_3

    .line 659
    :cond_c
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_f

    const-string p3, "picture.aisr"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_f

    .line 660
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_d

    goto :goto_2

    :cond_d
    const-string p3, "picture.low_blue"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_e

    goto :goto_3

    :cond_e
    move v5, v6

    goto :goto_3

    :cond_f
    :goto_2
    const/4 v5, 0x3

    .line 661
    :goto_3
    if-lt p2, v6, :cond_10

    if-gt p2, v5, :cond_10

    move v2, p2

    goto :goto_4

    :cond_10
    move v2, v6

    .line 663
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p0, p1, p2, v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->commit(Landroid/content/Context;Ljava/lang/String;II)Z

    move-result p0

    .line 664
    return p0
.end method

.method public static toggleState(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 0

    .line 483
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->currentLevel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    .line 484
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method private static waitForMemcFeedback(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;I)V
    .locals 3

    .line 965
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    if-eq v0, p1, :cond_0

    return-void

    .line 966
    :cond_0
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    sput-object v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    return-void

    .line 967
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->isNativeMemcSelectorVisible(Landroid/app/Dialog;)Z

    move-result v0

    const-string v2, "JMGO_V78_OEM_ROUTE"

    if-eqz v0, :cond_3

    .line 969
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->revealMemcOnly(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    .line 970
    iget-boolean p2, p1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;->feedbackRevealed:Z

    if-nez p2, :cond_2

    .line 971
    sput-object v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 972
    invoke-static {p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->discardHiddenMemcRoute(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    .line 973
    const-string p0, "MEMC_SOLO_SELECTOR_REVEAL_BLOCKED"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 974
    return-void

    .line 976
    :cond_2
    const-string p2, "MEMC_FEEDBACK_READY timeout_ms=2000"

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 977
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->rearmMemcFeedbackDismiss(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    goto :goto_0

    .line 978
    :cond_3
    const/16 v0, 0x1c

    if-ge p2, v0, :cond_4

    .line 979
    sget-object v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;I)V

    const-wide/16 p0, 0x64

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 981
    :cond_4
    sput-object v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->autoCloseMemcRequest:Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;

    .line 982
    invoke-static {p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->discardHiddenMemcRoute(Lcom/jmgo/setting/recovery/OEMExpandedBridge$Request;)V

    .line 983
    const-string p0, "MEMC_FEEDBACK_NOT_VISIBLE_AUTO_CLOSE_SKIPPED"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    :goto_0
    return-void
.end method

.method private static writeLevel(Landroid/content/Context;Ljava/lang/String;I)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 499
    const-string v0, "picture.eyeguard"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "com.jmgo.setting.data.light.EyeProData"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 500
    if-eqz p2, :cond_0

    const/4 p1, 0x2

    if-eq p2, p1, :cond_0

    return v3

    .line 501
    :cond_0
    const-string p1, "changeEyePMode"

    invoke-static {p0, v1, p1, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 502
    :cond_1
    const-string v0, "picture.low_blue"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 503
    const-string p1, "changLowBlueLight"

    invoke-static {p0, v1, p1, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 504
    :cond_2
    const-string v0, "projection.focus_move"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 505
    const-string p1, "com.jmgo.setting.data.projection.FocusData"

    const-string v0, "changeAutoFocusMove"

    invoke-static {p0, p1, v0, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 506
    :cond_3
    const-string v0, "picture.uniformity"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "com.jmgo.setting.data.projection.TrapezoidData"

    if-eqz v0, :cond_4

    .line 507
    const-string p1, "changeLumaEqual"

    invoke-static {p0, v1, p1, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 508
    :cond_4
    const-string v0, "picture.hdr"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x4

    if-eqz v0, :cond_7

    .line 509
    if-ltz p2, :cond_6

    if-le p2, v4, :cond_5

    goto :goto_0

    .line 512
    :cond_5
    const-string p1, "com.jmgo.setting.data.video.HdrData"

    const-string v0, "changeHdr"

    invoke-static {p0, p1, v0, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 509
    :cond_6
    :goto_0
    return v3

    .line 513
    :cond_7
    const-string v0, "projection.obstacle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 514
    const-string p1, "changeAutomaticTrapezoidBypass"

    invoke-static {p0, v1, p1, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 516
    :cond_8
    const-string v0, "projection.orientation"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 517
    const-string p1, "com.jmgo.setting.data.advance.ProjectModeData"

    const-string v0, "changeAutoDircetion"

    invoke-static {p0, p1, v0, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 519
    :cond_9
    const-string v0, "picture.aisr"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 520
    const-string p1, "com.jmgo.setting.data.video.AisrData"

    const-string v0, "changeAisr"

    invoke-static {p0, p1, v0, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 521
    :cond_a
    const-string v0, "picture.memc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 522
    invoke-static {p0}, Lcom/jmgo/setting/recovery/N5SUMHardwareProfile;->memcValidated(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_b

    return v3

    .line 523
    :cond_b
    const-string p1, "com.jmgo.setting.data.video.VideoCompData"

    const-string v0, "changeMfc"

    invoke-static {p0, p1, v0, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 524
    :cond_c
    const-string v0, "picture.imax"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 525
    const-string p1, "com.jmgo.setting.recovery.ImaxSettingsController"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 526
    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p1

    array-length v0, p1

    move v2, v3

    :goto_1
    if-ge v2, v0, :cond_e

    aget-object v5, p1, v2

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "apply"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 527
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    if-ne v6, v4, :cond_d

    .line 528
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, v1, v1, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v5, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 529
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 526
    :cond_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 531
    :cond_e
    return v3

    .line 532
    :cond_f
    const-string v0, "signal.refresh"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 533
    const-string p1, "com.jmgo.systemlibrary.tv.ApiPictureManager"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 534
    const-class v0, Landroid/content/Context;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v2, "getInstance"

    invoke-virtual {p1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 535
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setAutoHighRefreshRate"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 536
    :cond_10
    const-string v0, "picture.allm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "picture.vrr"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto/16 :goto_4

    .line 539
    :cond_11
    const-string v0, "audio.bass"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    const-string v1, "audio.keys"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_2

    .line 543
    :cond_12
    const-string v0, "audio.boot"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 544
    const-string p1, "com.jmgo.setting.data.audio.BootMusicdata"

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->data(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 545
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "changeBootSound"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p2, :cond_13

    move v3, v2

    :cond_13
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 546
    goto :goto_6

    :cond_14
    return v3

    .line 540
    :cond_15
    :goto_2
    const-string v1, "com.jmgo.setting.data.audio.AudioLivedata"

    invoke-static {p0, v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->data(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 541
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    const-string p1, "changeReduceBass"

    goto :goto_3

    :cond_16
    const-string p1, "changeSystemSound"

    :goto_3
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p2, :cond_17

    move v3, v2

    .line 542
    :cond_17
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    goto :goto_6

    .line 537
    :cond_18
    :goto_4
    nop

    .line 538
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    const-string p1, "changeAllmMode"

    goto :goto_5

    :cond_19
    const-string p1, "changeVrrMode"

    .line 537
    :goto_5
    const-string v0, "com.jmgo.setting.data.video.LowLatencyData"

    invoke-static {p0, v0, p1, p2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->nativeChange(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 547
    :goto_6
    return v2
.end method
