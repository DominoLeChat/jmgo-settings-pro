.class public final Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;
.super Ljava/lang/Object;
.source "SoundProfileCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/SoundProfileCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Profile"
.end annotation


# instance fields
.field private final gains:[I

.field public final id:Ljava/lang/String;

.field public final name:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;[I)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->name:Ljava/lang/String;

    invoke-virtual {p3}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->gains:[I

    .line 26
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;[ILcom/jmgo/setting/recovery/SoundProfileCatalog$1;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3}, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;-><init>(Ljava/lang/String;Ljava/lang/String;[I)V

    return-void
.end method

.method static synthetic access$100(Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)[I
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->gains:[I

    return-object p0
.end method


# virtual methods
.method public gains()[I
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->gains:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method
