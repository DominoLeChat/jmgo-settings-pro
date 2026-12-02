.class public final Lcom/jmgo/setting/recovery/SoundProfileCatalog;
.super Ljava/lang/Object;
.source "SoundProfileCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;
    }
.end annotation


# static fields
.field public static final BANDS:I = 0x5

.field public static final FORMAT:Ljava/lang/String; = "SP1"

.field public static final MAX_DB:I = 0x6

.field public static final MAX_PROFILES:I = 0x18

.field public static final MIN_DB:I = -0x6


# instance fields
.field private final profiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    return-void
.end method

.method public static isUnstructuredOrphanTail(Ljava/lang/String;)Z
    .locals 3

    .line 100
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_2

    const-string v1, "SP1\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 101
    :cond_0
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 102
    const/16 v1, 0x7c

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    .line 103
    const/16 v1, 0xd

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-gez p0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 102
    :goto_0
    return v0

    .line 100
    :cond_2
    :goto_1
    return v0
.end method

.method public static parse(Ljava/lang/String;)Lcom/jmgo/setting/recovery/SoundProfileCatalog;
    .locals 12

    .line 106
    new-instance v0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;-><init>()V

    .line 107
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 108
    :cond_0
    const-string v1, "\n"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 109
    array-length v1, p0

    const/4 v3, 0x1

    if-lt v1, v3, :cond_8

    const-string v1, "SP1"

    const/4 v4, 0x0

    aget-object v5, p0, v4

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 111
    array-length v1, p0

    const/16 v5, 0x1a

    if-gt v1, v5, :cond_7

    .line 112
    move v1, v3

    :goto_0
    array-length v5, p0

    if-ge v1, v5, :cond_5

    .line 113
    aget-object v5, p0, v1

    .line 114
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_1

    goto :goto_2

    .line 115
    :cond_1
    const-string v6, "\\|"

    invoke-virtual {v5, v6, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 116
    array-length v6, v5

    const/4 v7, 0x7

    if-ne v6, v7, :cond_4

    aget-object v6, v5, v4

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x32

    if-gt v6, v7, :cond_4

    .line 117
    aget-object v6, v5, v4

    invoke-static {v6}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v6

    .line 118
    invoke-virtual {v0, v6}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    move-result-object v7

    if-nez v7, :cond_3

    .line 119
    new-instance v7, Ljava/lang/String;

    invoke-static {}, Ljava/util/Base64;->getUrlDecoder()Ljava/util/Base64$Decoder;

    move-result-object v8

    aget-object v9, v5, v3

    invoke-virtual {v8, v9}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v8

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v8, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v7}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->validateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 120
    const-string v8, ""

    invoke-direct {v0, v7, v8}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->unique(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    const/4 v8, 0x5

    new-array v9, v8, [I

    .line 122
    move v10, v4

    :goto_1
    if-ge v10, v8, :cond_2

    add-int/lit8 v11, v10, 0x2

    aget-object v11, v5, v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    aput v11, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 123
    :cond_2
    iget-object v5, v0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    new-instance v8, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    invoke-static {v9}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->validateBands([I)[I

    move-result-object v9

    const/4 v10, 0x0

    invoke-direct {v8, v6, v7, v9, v10}, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;-><init>(Ljava/lang/String;Ljava/lang/String;[ILcom/jmgo/setting/recovery/SoundProfileCatalog$1;)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 118
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Duplicate profile ID"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 116
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Malformed row"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 125
    :cond_5
    iget-object p0, v0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v1, 0x18

    if-gt p0, v1, :cond_6

    .line 126
    return-object v0

    .line 125
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Too many profiles"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 111
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Too many rows"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 110
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unsupported profile format"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 107
    :cond_9
    :goto_3
    return-object v0
.end method

.method private unique(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 48
    sget-object v0, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    invoke-static {p1, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 49
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    iget-object v2, v1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->name:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 50
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Duplicate profile name"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 51
    :cond_2
    return-void
.end method

.method private static validateBands([I)[I
    .locals 4

    .line 42
    if-eqz p0, :cond_2

    array-length v0, p0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    .line 43
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p0, v1

    .line 44
    const/4 v3, -0x6

    if-lt v2, v3, :cond_0

    const/4 v3, 0x6

    if-gt v2, v3, :cond_0

    .line 43
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 44
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Band out of range"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 45
    :cond_1
    invoke-virtual {p0}, [I->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    return-object p0

    .line 42
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Exactly 5 bands"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static validateName(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 30
    if-eqz p0, :cond_5

    .line 31
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 32
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->codePointCount(II)I

    move-result v0

    .line 33
    const/4 v2, 0x1

    if-lt v0, v2, :cond_4

    const/16 v2, 0x24

    if-gt v0, v2, :cond_4

    .line 34
    move v0, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 35
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v2

    if-nez v2, :cond_0

    .line 34
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 35
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Control in name"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 36
    :cond_1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 37
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s684:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s685:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s686:Ljava/lang/String;

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s687:Ljava/lang/String;

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s688:Ljava/lang/String;

    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    :goto_1
    const/4 v3, 0x5

    if-ge v1, v3, :cond_3

    aget-object v3, v2, v1

    .line 38
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 37
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 38
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Reserved factory name"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 39
    :cond_3
    return-object p0

    .line 33
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Profile name length"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 30
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "No name"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public add(Ljava/lang/String;[I)Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x18

    if-ge v0, v1, :cond_0

    .line 61
    invoke-static {p1}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->validateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 62
    const-string v0, ""

    invoke-direct {p0, p1, v0}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->unique(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    new-instance v0, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->validateBands([I)[I

    move-result-object p2

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, p2, v2}, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;-><init>(Ljava/lang/String;Ljava/lang/String;[ILcom/jmgo/setting/recovery/SoundProfileCatalog$1;)V

    .line 64
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    return-object v0

    .line 60
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Profile capacity reached"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;
    .locals 3

    .line 56
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    iget-object v2, v1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 57
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public list()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;",
            ">;"
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public remove(Ljava/lang/String;)Z
    .locals 3

    .line 79
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    iget-object v2, v2, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 80
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    .line 79
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 82
    :cond_1
    return v0
.end method

.method public serialize()Ljava/lang/String;
    .locals 9

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SP1"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 86
    iget-object v2, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    .line 87
    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    move-result-object v4

    iget-object v5, v3, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->name:Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 88
    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v4

    .line 89
    iget-object v5, v3, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x7c

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    invoke-static {v3}, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->access$100(Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;)[I

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_0

    aget v7, v3, v5

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 91
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 92
    goto :goto_0

    .line 93
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public update(Ljava/lang/String;Ljava/lang/String;[I)Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;
    .locals 3

    .line 68
    invoke-static {p2}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->validateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p3}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->validateBands([I)[I

    move-result-object p3

    .line 69
    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->unique(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 71
    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    iget-object v1, v1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 72
    new-instance v1, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, p3, v2}, Lcom/jmgo/setting/recovery/SoundProfileCatalog$Profile;-><init>(Ljava/lang/String;Ljava/lang/String;[ILcom/jmgo/setting/recovery/SoundProfileCatalog$1;)V

    .line 73
    iget-object p1, p0, Lcom/jmgo/setting/recovery/SoundProfileCatalog;->profiles:Ljava/util/ArrayList;

    invoke-virtual {p1, v0, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 70
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 76
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Unknown profile"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
